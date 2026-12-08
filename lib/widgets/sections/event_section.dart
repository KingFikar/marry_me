import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../../data/wedding_data.dart';
import '../../theme/wedding_theme.dart';
import '../editorial_ornaments.dart';
import '../editorial_reveal.dart';
import '../luxury_decorations.dart';
import '../map_preview_stub.dart'
    if (dart.library.js_interop) '../map_preview_web.dart';

class EventSection extends StatelessWidget {
  const EventSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < 820;

    return Container(
      width: double.infinity,
      color: WeddingColors.alabaster,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 64,
        vertical: isMobile ? 72 : 104,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1080),
          child: Column(
            children: [
              const EditorialReveal(
                child: EditorialSectionHeader(
                  overline: 'Rangkaian Acara',
                  title: 'Save The Date',
                  subtitle:
                      'Merupakan suatu kehormatan dan kebahagiaan bagi kami apabila Bapak/Ibu/Saudara/i berkenan hadir untuk memberikan doa restu.',
                ),
              ),
              SizedBox(height: isMobile ? 48 : 68),
              if (isMobile)
                Column(
                  children: [
                    EditorialReveal(
                      child: _EventCard(event: WeddingData.events[0]),
                    ),
                    const SizedBox(height: 28),
                    EditorialReveal(
                      delay: const Duration(milliseconds: 140),
                      child: _EventCard(event: WeddingData.events[1]),
                    ),
                  ],
                )
              else
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: EditorialReveal(
                        child: _EventCard(
                          event: WeddingData.events[0],
                          minHeight: 580,
                        ),
                      ),
                    ),
                    const SizedBox(width: 32),
                    Expanded(
                      child: EditorialReveal(
                        delay: const Duration(milliseconds: 180),
                        child: _EventCard(
                          event: WeddingData.events[1],
                          minHeight: 580,
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EventCard extends StatelessWidget {
  const _EventCard({
    required this.event,
    this.minHeight = 0,
  });

  final WeddingEventDetail event;
  final double minHeight;

  void _handleActionFeedback(BuildContext context, String text, {String? copyValue}) {
    if (copyValue != null) {
      Clipboard.setData(ClipboardData(text: copyValue));
    }
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          text,
          style: WeddingTypography.body(
            color: WeddingColors.pureWhite,
            fontSize: 13,
          ),
        ),
        backgroundColor: WeddingColors.obsidian,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = event.isDarkCard;
    final bg = isDark ? WeddingColors.obsidian : WeddingColors.pureWhite;
    final fg = isDark ? WeddingColors.pureWhite : WeddingColors.obsidian;
    final muted = isDark ? WeddingColors.silver : WeddingColors.slate;
    final border = isDark ? WeddingColors.hairlineDark : WeddingColors.obsidian;

    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: minHeight),
      child: Container(
        decoration: BoxDecoration(
          color: bg,
          border: Border.all(color: border, width: 1),
          borderRadius: BorderRadius.circular(WeddingRadius.card),
          boxShadow: [
            BoxShadow(
              color:
                  WeddingColors.obsidian.withValues(alpha: isDark ? 0.16 : 0.06),
              blurRadius: 28,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: CornerFramingOverlay(
                padding: 14,
                size: 46,
                color: fg,
                opacity: 0.16,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(36),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  event.title,
                  textAlign: TextAlign.center,
                  style: WeddingTypography.editorialSubheading(
                    color: fg,
                    fontSize: 30,
                  ),
                ),
                const SizedBox(height: 18),
                FlourishDivider(width: 120, color: fg),
                const SizedBox(height: 22),
          _EventInfoRow(
            icon: Icons.calendar_today_outlined,
            text: event.dateLabel,
            color: fg,
          ),
          const SizedBox(height: 14),
          _EventInfoRow(
            icon: Icons.access_time_outlined,
            text: event.timeLabel,
            color: fg,
          ),
          const SizedBox(height: 24),
          Text(
            event.venueName,
            textAlign: TextAlign.center,
            style: WeddingTypography.editorialSubheading(
              color: fg,
              fontSize: 20,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            event.address,
            textAlign: TextAlign.center,
            style: WeddingTypography.body(color: muted, fontSize: 13),
          ),
          const SizedBox(height: 22),
          GoogleMapPreview(
            query: event.address,
            venueName: event.venueName,
            height: 190,
            isDark: isDark,
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              LuxuryButton(
                label: 'Buka Google Maps',
                icon: Icons.location_on_outlined,
                isOutlined: true,
                isLight: isDark,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                onPressed: () {
                  openExternalUrl(event.mapsUrl);
                  _handleActionFeedback(
                    context,
                    'Membuka Google Maps untuk ${event.venueName}...',
                    copyValue: event.mapsUrl,
                  );
                },
              ),
              LuxuryButton(
                label: 'Simpan Tanggal',
                icon: Icons.event_available_outlined,
                isOutlined: false,
                isLight: isDark,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                onPressed: () => _handleActionFeedback(
                  context,
                  'Jadwal ${event.title} (${event.dateLabel}, ${event.timeLabel}) siap disimpan.',
                ),
              ),
            ],
          ),
        ],
      ),
          ),
        ],
        ),
      ),
    );
  }
}

class _EventInfoRow extends StatelessWidget {
  const _EventInfoRow({
    required this.icon,
    required this.text,
    required this.color,
  });

  final IconData icon;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 15, color: color.withValues(alpha: 0.75)),
        const SizedBox(width: 10),
        Text(
          text,
          style: WeddingTypography.body(
            color: color,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

