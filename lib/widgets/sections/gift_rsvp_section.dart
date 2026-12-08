import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../../data/wedding_data.dart';
import '../../services/rsvp_service.dart';
import '../../theme/wedding_theme.dart';
import '../editorial_ornaments.dart';
import '../editorial_reveal.dart';
import '../luxury_decorations.dart';

class GiftRsvpSection extends StatefulWidget {
  const GiftRsvpSection({super.key});

  @override
  State<GiftRsvpSection> createState() => _GiftRsvpSectionState();
}

class _GiftRsvpSectionState extends State<GiftRsvpSection> {
  bool _showGiftDetails = false;

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _messageController = TextEditingController();
  final _rsvpService = RsvpService();
  String _attendance = 'Hadir';
  int _guestCount = 2;
  bool _isSubmitting = false;
  bool _isLoadingWishes = true;

  List<WeddingWish> _wishes = <WeddingWish>[];

  @override
  void initState() {
    super.initState();
    final toParam = Uri.base.queryParameters['to']?.trim();
    if (toParam != null && toParam.isNotEmpty) {
      _nameController.text = toParam;
    }
    _loadWishes();
  }

  Future<void> _loadWishes() async {
    final loaded = await _rsvpService.fetchWishes();
    if (!mounted) return;
    setState(() {
      _wishes = loaded;
      _isLoadingWishes = false;
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _copyText(String value, String label) {
    Clipboard.setData(ClipboardData(text: value));
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$label berhasil disalin: $value',
          style: WeddingTypography.body(
            color: WeddingColors.pureWhite,
            fontSize: 13,
          ),
        ),
        backgroundColor: WeddingColors.obsidian,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _submitRsvp() async {
    if (_isSubmitting || !_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    try {
      final newWish = await _rsvpService.submitWish(
        guestName: _nameController.text.trim(),
        attendance: _attendance,
        guestCount: _guestCount,
        message: _messageController.text.trim(),
      );

      if (!mounted) return;
      setState(() {
        _wishes = <WeddingWish>[newWish, ..._wishes];
        _nameController.clear();
        _messageController.clear();
        _isSubmitting = false;
      });

      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Terima kasih! Konfirmasi kehadiran & ucapan Anda telah tersimpan.',
            style: WeddingTypography.body(
              color: WeddingColors.pureWhite,
              fontSize: 13,
            ),
          ),
          backgroundColor: WeddingColors.obsidian,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _isSubmitting = false);
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Maaf, gagal mengirim RSVP. Silakan coba lagi.',
            style: WeddingTypography.body(
              color: WeddingColors.pureWhite,
              fontSize: 13,
            ),
          ),
          backgroundColor: WeddingColors.obsidian,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < 780;

    return Column(
      children: [
        // Digital Wedding Gift Band
        Container(
          width: double.infinity,
          color: WeddingColors.silkIvory,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 24 : 64,
            vertical: isMobile ? 72 : 96,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 880),
              child: Column(
                children: [
                  const EditorialReveal(
                    child: EditorialSectionHeader(
                      overline: 'Tanda Kasih',
                      title: 'Wedding Gift',
                      subtitle:
                          'Doa restu Anda adalah hadiah terindah bagi kami. Namun, jika Anda ingin memberikan tanda kasih secara digital, Anda dapat melalui tautan di bawah ini.',
                    ),
                  ),
                  const SizedBox(height: 36),
                  LuxuryButton(
                    label: _showGiftDetails
                        ? 'Tutup Amplop Digital'
                        : 'Kirim Hadiah Digital',
                    icon: Icons.card_giftcard_outlined,
                    isOutlined: !_showGiftDetails,
                    onPressed: () {
                      setState(() => _showGiftDetails = !_showGiftDetails);
                    },
                  ),
                  AnimatedCrossFade(
                    firstChild: const SizedBox.shrink(),
                    secondChild: Padding(
                      padding: const EdgeInsets.only(top: 40),
                      child: Column(
                        children: [
                          if (isMobile)
                            Column(
                              children: [
                                for (int i = 0;
                                    i < WeddingData.bankAccounts.length;
                                    i++) ...[
                                  _BankCard(
                                    account: WeddingData.bankAccounts[i],
                                    onCopy: () => _copyText(
                                      WeddingData.bankAccounts[i].accountNumber
                                          .replaceAll(' ', ''),
                                      'Nomor Rekening ${WeddingData.bankAccounts[i].bankName}',
                                    ),
                                  ),
                                  if (i < WeddingData.bankAccounts.length - 1)
                                    const SizedBox(height: 20),
                                ],
                              ],
                            )
                          else
                            Row(
                              children: [
                                Expanded(
                                  child: _BankCard(
                                    account: WeddingData.bankAccounts[0],
                                    onCopy: () => _copyText(
                                      WeddingData.bankAccounts[0].accountNumber
                                          .replaceAll(' ', ''),
                                      'Nomor Rekening BCA',
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 24),
                                Expanded(
                                  child: _BankCard(
                                    account: WeddingData.bankAccounts[1],
                                    onCopy: () => _copyText(
                                      WeddingData.bankAccounts[1].accountNumber
                                          .replaceAll(' ', ''),
                                      'Nomor Rekening Mandiri',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          const SizedBox(height: 24),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: WeddingColors.pureWhite,
                              border: Border.all(
                                color: WeddingColors.hairlineLight,
                              ),
                              borderRadius:
                                  BorderRadius.circular(WeddingRadius.card),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  'ALAMAT PENGIRIMAN KADO',
                                  style: WeddingTypography.overline(
                                    color: WeddingColors.slate,
                                    fontSize: 10,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  WeddingData.giftDeliveryAddress,
                                  textAlign: TextAlign.center,
                                  style: WeddingTypography.body(
                                    color: WeddingColors.obsidian,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                const SizedBox(height: 14),
                                LuxuryButton(
                                  label: 'Salin Alamat',
                                  icon: Icons.copy_outlined,
                                  isOutlined: true,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                    vertical: 10,
                                  ),
                                  onPressed: () => _copyText(
                                    WeddingData.giftDeliveryAddress,
                                    'Alamat pengiriman',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    crossFadeState: _showGiftDetails
                        ? CrossFadeState.showSecond
                        : CrossFadeState.showFirst,
                    duration: const Duration(milliseconds: 350),
                  ),
                ],
              ),
            ),
          ),
        ),

        // RSVP & Wishes Band
        Container(
          width: double.infinity,
          color: WeddingColors.alabaster,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 24 : 64,
            vertical: isMobile ? 72 : 104,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Column(
                children: [
                  const EditorialReveal(
                    child: EditorialSectionHeader(
                      overline: 'Konfirmasi & Doa',
                      title: 'RSVP & Wishes',
                      subtitle:
                          'Mohon konfirmasikan kehadiran Anda dan tuliskan doa restu untuk kedua mempelai.',
                    ),
                  ),
                  SizedBox(height: isMobile ? 40 : 56),
                  EditorialReveal(
                    delay: const Duration(milliseconds: 120),
                    child: Container(
                      padding: EdgeInsets.all(isMobile ? 24 : 40),
                    decoration: BoxDecoration(
                      color: WeddingColors.pureWhite,
                      border: Border.all(
                        color: WeddingColors.obsidian,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(WeddingRadius.card),
                      boxShadow: [
                        BoxShadow(
                          color: WeddingColors.obsidian.withValues(alpha: 0.06),
                          blurRadius: 24,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildFieldLabel('NAMA LENGKAP'),
                          const SizedBox(height: 8),
                          TextFormField(
                            controller: _nameController,
                            decoration: _inputDecoration('Masukkan nama Anda'),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Mohon isi nama Anda';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 22),
                          _buildFieldLabel('KONFIRMASI KEHADIRAN'),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: ['Hadir', 'Tidak Hadir', 'Masih Ragu']
                                .map((option) {
                              final selected = _attendance == option;
                              return ChoiceChip(
                                label: Text(option),
                                selected: selected,
                                onSelected: (_) {
                                  setState(() => _attendance = option);
                                },
                                selectedColor: WeddingColors.obsidian,
                                backgroundColor: WeddingColors.pureWhite,
                                side: const BorderSide(
                                  color: WeddingColors.obsidian,
                                  width: 1,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    WeddingRadius.badge,
                                  ),
                                ),
                                labelStyle: WeddingTypography.body(
                                  color: selected
                                      ? WeddingColors.pureWhite
                                      : WeddingColors.obsidian,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                ),
                              );
                            }).toList(),
                          ),
                          if (_attendance == 'Hadir') ...[
                            const SizedBox(height: 22),
                            _buildFieldLabel('JUMLAH TAMU'),
                            const SizedBox(height: 8),
                            DropdownButtonFormField<int>(
                              initialValue: _guestCount,
                              decoration: _inputDecoration('Pilih jumlah tamu'),
                              items: [1, 2, 3, 4]
                                  .map(
                                    (count) => DropdownMenuItem<int>(
                                      value: count,
                                      child: Text('$count Orang'),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (val) {
                                if (val != null) {
                                  setState(() => _guestCount = val);
                                }
                              },
                            ),
                          ],
                          const SizedBox(height: 22),
                          _buildFieldLabel('UCAPAN & DOA RESTU'),
                          const SizedBox(height: 8),
                          TextFormField(
                            controller: _messageController,
                            maxLines: 4,
                            decoration: _inputDecoration(
                              'Tuliskan ucapan dan doa terbaik Anda untuk mempelai...',
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Mohon tuliskan ucapan Anda';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 28),
                          LuxuryButton(
                            label: _isSubmitting
                                ? 'Mengirim Konfirmasi...'
                                : 'Kirim Konfirmasi & Ucapan',
                            icon: _isSubmitting
                                ? Icons.hourglass_top_rounded
                                : Icons.send_outlined,
                            onPressed: _isSubmitting ? () {} : _submitRsvp,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                  const SizedBox(height: 52),
                  _RsvpStatsRow(wishes: _wishes),
                  const SizedBox(height: 28),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'UCAPAN TERBARU (${_wishes.length})',
                      style: WeddingTypography.overline(
                        color: WeddingColors.obsidian,
                        fontSize: 11,
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  if (_isLoadingWishes)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 28),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: WeddingColors.obsidian,
                          strokeWidth: 1.5,
                        ),
                      ),
                    )
                  else if (_wishes.isEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(28),
                      decoration: BoxDecoration(
                        color: WeddingColors.pureWhite,
                        border: Border.all(color: WeddingColors.hairlineLight),
                        borderRadius:
                            BorderRadius.circular(WeddingRadius.medium),
                      ),
                      child: Text(
                        'Belum ada ucapan. Jadilah yang pertama mengirimkan doa restu untuk kedua mempelai.',
                        textAlign: TextAlign.center,
                        style: WeddingTypography.body(
                          color: WeddingColors.slate,
                          fontSize: 13.5,
                        ),
                      ),
                    )
                  else
                    for (final wish in _wishes) ...[
                      _WishCard(wish: wish),
                      const SizedBox(height: 16),
                    ],
                ],
              ),
            ),
          ),
        ),

        // Editorial Footer (Obsidian)
        Container(
          width: double.infinity,
          color: WeddingColors.obsidian,
          child: Stack(
            children: [
              const Positioned.fill(
                child: SubtleAmbientGlow(isDark: true),
              ),
              Positioned.fill(
                child: CornerFramingOverlay(
                  padding: isMobile ? 16 : 36,
                  size: isMobile ? 44 : 60,
                  opacity: 0.2,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: isMobile ? 56 : 72,
                ),
                child: Center(
                  child: Column(
                    children: [
                      const MonogramCrest(
                        initials: WeddingData.monogram,
                        size: 56,
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Terima Kasih',
                        style: WeddingTypography.script(
                          color: WeddingColors.pureWhite,
                          fontSize: 46,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        WeddingData.coupleDisplay.toUpperCase(),
                        style: WeddingTypography.overline(
                          color: WeddingColors.silver,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 22),
                      const FlourishDivider(
                        width: 150,
                        color: WeddingColors.pureWhite,
                      ),
                      const SizedBox(height: 18),
                      Text(
                        '12 . 12 . 2026  —  BIMA, NTB',
                        style: WeddingTypography.overline(
                          color: WeddingColors.slate,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFieldLabel(String text) {
    return Text(
      text,
      style: WeddingTypography.overline(
        color: WeddingColors.obsidian,
        fontSize: 10,
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: WeddingTypography.body(
        color: WeddingColors.slate,
        fontSize: 13,
      ),
      filled: true,
      fillColor: WeddingColors.alabaster,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(WeddingRadius.control),
        borderSide: const BorderSide(color: WeddingColors.hairlineLight),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(WeddingRadius.control),
        borderSide: const BorderSide(color: WeddingColors.hairlineLight),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(WeddingRadius.control),
        borderSide: const BorderSide(color: WeddingColors.obsidian, width: 1.2),
      ),
    );
  }
}

class _BankCard extends StatelessWidget {
  const _BankCard({
    required this.account,
    required this.onCopy,
  });

  final BankGiftAccount account;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: WeddingColors.obsidian,
        border: Border.all(color: WeddingColors.hairlineDark),
        borderRadius: BorderRadius.circular(WeddingRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                account.bankName,
                style: WeddingTypography.overline(
                  color: WeddingColors.silver,
                  fontSize: 10,
                ),
              ),
              Icon(
                Icons.credit_card,
                size: 18,
                color: WeddingColors.pureWhite.withValues(alpha: 0.55),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            account.accountNumber,
            style: WeddingTypography.editorialSubheading(
              color: WeddingColors.pureWhite,
              fontSize: 22,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'a.n. ${account.accountHolder}',
            style: WeddingTypography.body(
              color: WeddingColors.silver,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 20),
          LuxuryButton(
            label: 'Salin Nomor',
            icon: Icons.copy_outlined,
            isOutlined: true,
            isLight: true,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            onPressed: onCopy,
          ),
        ],
      ),
    );
  }
}

class _WishCard extends StatelessWidget {
  const _WishCard({required this.wish});

  final WeddingWish wish;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: WeddingColors.pureWhite,
        border: Border.all(color: WeddingColors.hairlineLight),
        borderRadius: BorderRadius.circular(WeddingRadius.medium),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  wish.guestName,
                  style: WeddingTypography.editorialSubheading(
                    color: WeddingColors.obsidian,
                    fontSize: 18,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: wish.attendance == 'Hadir'
                      ? WeddingColors.obsidian
                      : WeddingColors.silkIvory,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  wish.attendance == 'Hadir'
                      ? 'HADIR (${wish.guestCount})'
                      : wish.attendance.toUpperCase(),
                  style: WeddingTypography.overline(
                    color: wish.attendance == 'Hadir'
                        ? WeddingColors.pureWhite
                        : WeddingColors.obsidian,
                    fontSize: 9,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            wish.message,
            style: WeddingTypography.body(
              color: WeddingColors.graphite,
              fontSize: 13.5,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            wish.timestampLabel,
            style: WeddingTypography.body(
              color: WeddingColors.slate,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

class _RsvpStatsRow extends StatelessWidget {
  const _RsvpStatsRow({required this.wishes});

  final List<WeddingWish> wishes;

  @override
  Widget build(BuildContext context) {
    final attendingCount = wishes
        .where((w) => w.attendance == 'Hadir')
        .fold<int>(0, (sum, w) => sum + (w.guestCount > 0 ? w.guestCount : 1));
    final absentCount =
        wishes.where((w) => w.attendance == 'Tidak Hadir').length;
    final totalWishes = wishes.length;

    return Row(
      children: [
        Expanded(
          child: _StatTile(
            count: attendingCount,
            label: 'TAMU HADIR',
            isDark: true,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatTile(
            count: absentCount,
            label: 'BERHALANGAN',
            isDark: false,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatTile(
            count: totalWishes,
            label: 'UCAPAN',
            isDark: false,
          ),
        ),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.count,
    required this.label,
    required this.isDark,
  });

  final int count;
  final String label;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final bg = isDark ? WeddingColors.obsidian : WeddingColors.pureWhite;
    final fg = isDark ? WeddingColors.pureWhite : WeddingColors.obsidian;
    final muted = isDark ? WeddingColors.silver : WeddingColors.slate;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: bg,
        border: Border.all(
          color: isDark ? WeddingColors.obsidian : WeddingColors.hairlineLight,
        ),
        borderRadius: BorderRadius.circular(WeddingRadius.medium),
      ),
      child: Column(
        children: [
          Text(
            count.toString(),
            style: WeddingTypography.countdownNumber(
              color: fg,
              fontSize: 28,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: WeddingTypography.overline(
              color: muted,
              fontSize: 9,
            ),
          ),
        ],
      ),
    );
  }
}

