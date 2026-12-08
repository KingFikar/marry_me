import 'package:material_ui/material_ui.dart';
import '../data/wedding_data.dart';
import '../theme/wedding_theme.dart';
import 'editorial_ornaments.dart';
import 'editorial_reveal.dart';
import 'luxury_decorations.dart';
import 'monochrome_photo.dart';

class CoverOverlay extends StatefulWidget {
  const CoverOverlay({
    super.key,
    required this.guestName,
    required this.onOpenInvitation,
  });

  final String guestName;
  final VoidCallback onOpenInvitation;

  @override
  State<CoverOverlay> createState() => _CoverOverlayState();
}

class _CoverOverlayState extends State<CoverOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _crestPulseController;
  late final Animation<double> _crestScale;

  @override
  void initState() {
    super.initState();
    _crestPulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    )..repeat(reverse: true);
    _crestScale = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _crestPulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _crestPulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isMobile = size.width < 600;

    return Material(
      color: WeddingColors.obsidian,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background monochrome couple photo
          const MonochromePhoto(
            imageUrl: WeddingData.coverPhotoUrl,
            fit: BoxFit.cover,
            darkOverlayOpacity: 0.62,
            isMonochrome: true,
            placeholderLabel: WeddingData.monogram,
          ),

          // Dramatic radial/vertical noir vignette
          IgnorePointer(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    WeddingColors.obsidian.withValues(alpha: 0.72),
                    WeddingColors.obsidian.withValues(alpha: 0.35),
                    WeddingColors.obsidian.withValues(alpha: 0.88),
                  ],
                  stops: const [0.0, 0.45, 1.0],
                ),
              ),
            ),
          ),

          // Subtle atmospheric floating light particles
          const Positioned.fill(
            child: FloatingBokehParticles(particleCount: 20),
          ),

          // Editorial inner hairline border + botanical corner flourishes
          IgnorePointer(
            child: Padding(
              padding: EdgeInsets.all(isMobile ? 16 : 32),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: WeddingColors.pureWhite.withValues(alpha: 0.24),
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(WeddingRadius.card),
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: CornerFramingOverlay(
              padding: isMobile ? 26 : 44,
              size: isMobile ? 54 : 74,
              opacity: 0.34,
            ),
          ),

          // Center content with staggered luxury entrance
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 32 : 48,
                  vertical: 40,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    StaggeredEntrance(
                      delay: const Duration(milliseconds: 100),
                      child: ScaleTransition(
                        scale: _crestScale,
                        child: const MonogramCrest(
                          initials: WeddingData.monogram,
                          size: 68,
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    StaggeredEntrance(
                      delay: const Duration(milliseconds: 220),
                      child: Text(
                        'THE WEDDING INVITATION',
                        textAlign: TextAlign.center,
                        style: WeddingTypography.overline(
                          color: WeddingColors.silver,
                          fontSize: 11,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    StaggeredEntrance(
                      delay: const Duration(milliseconds: 340),
                      child: Text(
                        WeddingData.coupleDisplay,
                        textAlign: TextAlign.center,
                        style: WeddingTypography.displayHero(context),
                      ),
                    ),
                    const SizedBox(height: 14),
                    StaggeredEntrance(
                      delay: const Duration(milliseconds: 440),
                      child: Text(
                        WeddingData.weddingDateReadable.toUpperCase(),
                        textAlign: TextAlign.center,
                        style: WeddingTypography.overline(
                          color: WeddingColors.pureWhite.withValues(alpha: 0.8),
                          fontSize: 12,
                        ),
                      ),
                    ),
                    SizedBox(height: isMobile ? 40 : 56),
                    StaggeredEntrance(
                      delay: const Duration(milliseconds: 560),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 28,
                          vertical: 20,
                        ),
                        decoration: BoxDecoration(
                          color: WeddingColors.obsidian.withValues(alpha: 0.55),
                          border: Border.all(
                            color: WeddingColors.pureWhite.withValues(alpha: 0.22),
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(WeddingRadius.medium),
                        ),
                        child: Column(
                          children: [
                            Text(
                              'KEPADA YTH. BAPAK/IBU/SAUDARA/I',
                              textAlign: TextAlign.center,
                              style: WeddingTypography.overline(
                                color: WeddingColors.silver,
                                fontSize: 10,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              widget.guestName,
                              textAlign: TextAlign.center,
                              style: WeddingTypography.editorialSubheading(
                                color: WeddingColors.pureWhite,
                                fontSize: isMobile ? 20 : 24,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    StaggeredEntrance(
                      delay: const Duration(milliseconds: 680),
                      child: LuxuryButton(
                        label: 'Buka Undangan',
                        icon: Icons.mail_outline_rounded,
                        isLight: true,
                        onPressed: widget.onOpenInvitation,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 34,
                          vertical: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
