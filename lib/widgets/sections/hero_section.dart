import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../../data/wedding_data.dart';
import '../../theme/wedding_theme.dart';
import '../editorial_reveal.dart';
import '../luxury_decorations.dart';
import '../monochrome_photo.dart';

class HeroSection extends StatefulWidget {
  const HeroSection({
    super.key,
    required this.onScrollToCouple,
    this.isInvitationOpened = true,
  });

  final VoidCallback onScrollToCouple;
  final bool isInvitationOpened;

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with TickerProviderStateMixin {
  late Timer _timer;
  late Duration _remaining;
  late final AnimationController _kenBurnsController;
  late final Animation<double> _kenBurnsScale;
  late final AnimationController _scrollBounceController;
  late final Animation<double> _scrollBounceOffset;

  @override
  void initState() {
    super.initState();
    _remaining = _computeRemaining();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        setState(() {
          _remaining = _computeRemaining();
        });
      }
    });

    _kenBurnsController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 18),
    )..repeat(reverse: true);
    _kenBurnsScale = Tween<double>(begin: 1.0, end: 1.07).animate(
      CurvedAnimation(parent: _kenBurnsController, curve: Curves.easeInOut),
    );

    _scrollBounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);
    _scrollBounceOffset = Tween<double>(begin: 0.0, end: 7.0).animate(
      CurvedAnimation(parent: _scrollBounceController, curve: Curves.easeInOut),
    );
  }

  Duration _computeRemaining() {
    final diff = WeddingData.weddingDateTime.difference(DateTime.now());
    return diff.isNegative ? Duration.zero : diff;
  }

  @override
  void dispose() {
    _timer.cancel();
    _kenBurnsController.dispose();
    _scrollBounceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isMobile = size.width < 600;
    final heroHeight = (size.height * 0.92).clamp(620.0, 920.0);

    final days = _remaining.inDays;
    final hours = _remaining.inHours.remainder(24);
    final minutes = _remaining.inMinutes.remainder(60);
    final seconds = _remaining.inSeconds.remainder(60);

    return SizedBox(
      height: heroHeight,
      width: double.infinity,
      child: ClipRect(
        child: Stack(
          fit: StackFit.expand,
          children: [
            ScaleTransition(
              scale: _kenBurnsScale,
              child: const MonochromePhoto(
                imageUrl: WeddingData.heroPhotoUrl,
                fit: BoxFit.cover,
                darkOverlayOpacity: 0.52,
                isMonochrome: true,
                placeholderLabel: WeddingData.monogram,
              ),
            ),
            IgnorePointer(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      WeddingColors.obsidian.withValues(alpha: 0.7),
                      WeddingColors.obsidian.withValues(alpha: 0.25),
                      WeddingColors.obsidian.withValues(alpha: 0.92),
                    ],
                    stops: const [0.0, 0.45, 1.0],
                  ),
                ),
              ),
            ),
            const Positioned.fill(
              child: FloatingBokehParticles(particleCount: 16),
            ),
            Positioned.fill(
              child: CornerFramingOverlay(
                padding: isMobile ? 20 : 40,
                size: isMobile ? 48 : 68,
                opacity: 0.24,
              ),
            ),
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 48),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 48),
                    StaggeredEntrance(
                      active: widget.isInvitationOpened,
                      delay: const Duration(milliseconds: 250),
                      child: Text(
                        'WE ARE GETTING MARRIED',
                        textAlign: TextAlign.center,
                        style: WeddingTypography.overline(
                          color: WeddingColors.silver,
                          fontSize: isMobile ? 10 : 12,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    StaggeredEntrance(
                      active: widget.isInvitationOpened,
                      delay: const Duration(milliseconds: 400),
                      child: Text(
                        WeddingData.coupleDisplay,
                        textAlign: TextAlign.center,
                        style: WeddingTypography.displayHero(context),
                      ),
                    ),
                    const SizedBox(height: 18),
                    StaggeredEntrance(
                      active: widget.isInvitationOpened,
                      delay: const Duration(milliseconds: 520),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                            child: Container(
                              constraints: BoxConstraints(
                                maxWidth: isMobile ? 24 : 48,
                              ),
                              height: 1,
                              color: WeddingColors.pureWhite
                                  .withValues(alpha: 0.45),
                            ),
                          ),
                          Flexible(
                            flex: 4,
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 14),
                              child: Text(
                                '${WeddingData.weddingDateReadable.toUpperCase()}  •  ${WeddingData.weddingLocationShort.toUpperCase()}',
                                textAlign: TextAlign.center,
                                style: WeddingTypography.overline(
                                  color: WeddingColors.pureWhite
                                      .withValues(alpha: 0.85),
                                  fontSize: isMobile ? 9.5 : 11,
                                ),
                              ),
                            ),
                          ),
                          Flexible(
                            child: Container(
                              constraints: BoxConstraints(
                                maxWidth: isMobile ? 24 : 48,
                              ),
                              height: 1,
                              color: WeddingColors.pureWhite
                                  .withValues(alpha: 0.45),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: isMobile ? 36 : 52),
                    StaggeredEntrance(
                      active: widget.isInvitationOpened,
                      delay: const Duration(milliseconds: 660),
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        spacing: isMobile ? 10 : 18,
                        runSpacing: 12,
                        children: [
                          _CountdownTile(
                            value: days,
                            label: 'HARI',
                            isMobile: isMobile,
                          ),
                          _CountdownTile(
                            value: hours,
                            label: 'JAM',
                            isMobile: isMobile,
                          ),
                          _CountdownTile(
                            value: minutes,
                            label: 'MENIT',
                            isMobile: isMobile,
                          ),
                          _CountdownTile(
                            value: seconds,
                            label: 'DETIK',
                            isMobile: isMobile,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: isMobile ? 36 : 48),
                    StaggeredEntrance(
                      active: widget.isInvitationOpened,
                      delay: const Duration(milliseconds: 800),
                      child: MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: GestureDetector(
                          onTap: widget.onScrollToCouple,
                          child: AnimatedBuilder(
                            animation: _scrollBounceOffset,
                            builder: (context, child) {
                              return Transform.translate(
                                offset: Offset(0, _scrollBounceOffset.value),
                                child: child,
                              );
                            },
                            child: Column(
                              children: [
                                Text(
                                  'SCROLL DOWN',
                                  style: WeddingTypography.overline(
                                    color: WeddingColors.pureWhite
                                        .withValues(alpha: 0.7),
                                    fontSize: 9,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  color: WeddingColors.pureWhite
                                      .withValues(alpha: 0.75),
                                  size: 22,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CountdownTile extends StatelessWidget {
  const _CountdownTile({
    required this.value,
    required this.label,
    required this.isMobile,
  });

  final int value;
  final String label;
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    final boxWidth = isMobile ? 68.0 : 92.0;
    final boxHeight = isMobile ? 74.0 : 96.0;
    final formatted = value.toString().padLeft(2, '0');

    return Container(
      width: boxWidth,
      height: boxHeight,
      decoration: BoxDecoration(
        color: WeddingColors.obsidian.withValues(alpha: 0.55),
        border: Border.all(
          color: WeddingColors.pureWhite.withValues(alpha: 0.28),
          width: 1,
        ),
        borderRadius: BorderRadius.circular(WeddingRadius.medium),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 280),
            transitionBuilder: (child, animation) {
              return FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 0.18),
                    end: Offset.zero,
                  ).animate(animation),
                  child: child,
                ),
              );
            },
            child: Text(
              formatted,
              key: ValueKey<String>(formatted),
              style: WeddingTypography.countdownNumber(
                fontSize: isMobile ? 28 : 38,
                color: WeddingColors.pureWhite,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: WeddingTypography.overline(
              color: WeddingColors.silver,
              fontSize: 9,
            ),
          ),
        ],
      ),
    );
  }
}
