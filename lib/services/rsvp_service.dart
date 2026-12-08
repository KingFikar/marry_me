import 'dart:convert';
import 'package:http/http.dart' as http;
import '../data/wedding_data.dart';
import 'rsvp_storage_stub.dart'
    if (dart.library.js_interop) 'rsvp_storage_web.dart';

/// Handles persistent RSVP & Wishes storage.
///
/// - When [supabaseUrl] and [supabaseAnonKey] are filled in, RSVPs are stored
///   in Supabase Postgres so every guest sees live updates after hosting.
/// - Also caches in browser localStorage so submissions persist across reloads
///   even before cloud keys are configured.
class RsvpService {
  RsvpService({http.Client? client}) : _client = client ?? http.Client();

  /// Isi kedua nilai ini dari Project Settings > API di dashboard Supabase Anda
  /// agar data RSVP tersimpan secara online untuk semua tamu undangan.
  static const String supabaseUrl = 'https://cedntpcbsythjutaqsyr.supabase.co';
  static const String supabaseAnonKey = 'sb_publishable_e-SKniDZ7-KJMO-CvriVbg_EF05l0Ux';

  static const String _localStorageKey = 'marry_me_rsvp_wishes_v1';
  final http.Client _client;

  bool get isCloudConfigured =>
      supabaseUrl.trim().isNotEmpty && supabaseAnonKey.trim().isNotEmpty;

  Map<String, String> get _supabaseHeaders {
    final headers = <String, String>{
      'apikey': supabaseAnonKey,
      'Content-Type': 'application/json',
      'Prefer': 'return=representation',
    };
    if (!supabaseAnonKey.startsWith('sb_')) {
      headers['Authorization'] = 'Bearer $supabaseAnonKey';
    }
    return headers;
  }

  Future<List<WeddingWish>> fetchWishes() async {
    if (isCloudConfigured) {
      try {
        final uri = Uri.parse(
          '$supabaseUrl/rest/v1/rsvp_wishes?select=*&order=created_at.desc',
        );
        final response = await _client
            .get(uri, headers: _supabaseHeaders)
            .timeout(const Duration(seconds: 8));

        if (response.statusCode >= 200 && response.statusCode < 300) {
          final List<dynamic> decoded = jsonDecode(response.body) as List<dynamic>;
          final cloudWishes = decoded
              .whereType<Map<String, dynamic>>()
              .map(_wishFromJson)
              .toList();
          _saveLocalWishes(cloudWishes);
          return cloudWishes;
        }
      } catch (_) {
        // Fall back to local cache if network fails.
      }
    }

    return _loadLocalWishes();
  }

  Future<WeddingWish> submitWish({
    required String guestName,
    required String attendance,
    required int guestCount,
    required String message,
  }) async {
    final effectiveCount = attendance == 'Hadir' ? guestCount : 0;
    final newWish = WeddingWish(
      guestName: guestName,
      attendance: attendance,
      guestCount: effectiveCount,
      message: message,
      timestampLabel: 'Baru saja',
    );

    if (isCloudConfigured) {
      final uri = Uri.parse('$supabaseUrl/rest/v1/rsvp_wishes');
      final body = jsonEncode(<String, dynamic>{
        'guest_name': guestName,
        'attendance': attendance,
        'guest_count': effectiveCount,
        'message': message,
      });

      final response = await _client
          .post(uri, headers: _supabaseHeaders, body: body)
          .timeout(const Duration(seconds: 10));

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw Exception(
          'Gagal menyimpan RSVP ke server (${response.statusCode}): ${response.body}',
        );
      }
    }

    final current = _loadLocalWishes();
    _saveLocalWishes(<WeddingWish>[newWish, ...current]);

    return newWish;
  }

  List<WeddingWish> _loadLocalWishes() {
    final raw = readLocalStorage(_localStorageKey);
    if (raw == null || raw.isEmpty) return <WeddingWish>[];
    try {
      final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(_wishFromJson)
          .toList();
    } catch (_) {
      return <WeddingWish>[];
    }
  }

  void _saveLocalWishes(List<WeddingWish> wishes) {
    final encoded = jsonEncode(wishes.map(_wishToJson).toList());
    writeLocalStorage(_localStorageKey, encoded);
  }

  WeddingWish _wishFromJson(Map<String, dynamic> map) {
    final createdAtRaw = map['created_at'] as String?;
    final timestampLabel = (map['timestamp_label'] as String?) ??
        _formatRelativeTime(createdAtRaw);

    return WeddingWish(
      guestName: (map['guest_name'] as String?) ?? 'Tamu Undangan',
      attendance: (map['attendance'] as String?) ?? 'Hadir',
      guestCount: (map['guest_count'] as num?)?.toInt() ?? 1,
      message: (map['message'] as String?) ?? '',
      timestampLabel: timestampLabel,
    );
  }

  Map<String, dynamic> _wishToJson(WeddingWish wish) => <String, dynamic>{
        'guest_name': wish.guestName,
        'attendance': wish.attendance,
        'guest_count': wish.guestCount,
        'message': wish.message,
        'timestamp_label': wish.timestampLabel,
      };

  String _formatRelativeTime(String? isoString) {
    if (isoString == null || isoString.isEmpty) return 'Baru saja';
    final parsed = DateTime.tryParse(isoString)?.toLocal();
    if (parsed == null) return 'Baru saja';
    final diff = DateTime.now().difference(parsed);
    if (diff.inMinutes < 1) return 'Baru saja';
    if (diff.inHours < 1) return '${diff.inMinutes} menit yang lalu';
    if (diff.inDays < 1) return '${diff.inHours} jam yang lalu';
    return '${diff.inDays} hari yang lalu';
  }
}

