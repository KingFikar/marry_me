import 'package:material_ui/material_ui.dart';

import '../../data/wedding_data.dart';
import '../../theme/wedding_theme.dart';
import '../editorial_ornaments.dart';
import '../editorial_reveal.dart';
import '../luxury_decorations.dart';
import '../monochrome_photo.dart';

class CoupleSection extends StatelessWidget {
  const CoupleSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < 780;

    return Column(
      children: [
        // Sacred Quote Band (Obsidian) with subtle glow & botanical corners
        Container(
          width: double.infinity,
          color: WeddingColors.obsidian,
          child: Stack(
            children: [
              const Positioned.fill(child: SubtleAmbientGlow(isDark: true)),
              Positioned.fill(
                child: CornerFramingOverlay(
                  padding: isMobile ? 16 : 36,
                  size: isMobile ? 46 : 64,
                  opacity: 0.22,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 28 : 64,
                  vertical: isMobile ? 64 : 88,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 740),
                    child: EditorialReveal(
                      child: Column(
                        children: [
                          const MonogramCrest(
                            initials: WeddingData.monogram,
                            size: 52,
                            color: WeddingColors.pureWhite,
                          ),
                          const SizedBox(height: 28),
                          Text(
                            WeddingData.sacredQuote,
                            textAlign: TextAlign.center,
                            style: WeddingTypography.quote(
                              fontSize: isMobile ? 18 : 22,
                              color: WeddingColors.pureWhite.withValues(
                                alpha: 0.92,
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          const FlourishDivider(
                            width: 140,
                            color: WeddingColors.pureWhite,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            WeddingData.sacredQuoteSource,
                            style: WeddingTypography.overline(
                              color: WeddingColors.silver,
                              fontSize: 11,
                            ),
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

        // Bride & Groom Profile Band (Alabaster)
        Container(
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
                      overline: 'Mempelai Berbahagia',
                      title: 'The Bride & Groom',
                      subtitle: 'Dengan memohon rahmat dan rida Allah Subhanahu wa Ta’ala serta mengharap keberkahan-Nya dalam menjalankan sunah Rasulullah SAW, kami bermaksud menyelenggarakan pernikahan putra-putri kami.',
                    ),
                  ),
                  SizedBox(height: isMobile ? 48 : 72),
                  if (isMobile)
                    Column(
                      children: [
                        EditorialReveal(
                          child: _CoupleProfileCard(person: WeddingData.bride),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 36),
                          child: _AmpersandDivider(),
                        ),
                        EditorialReveal(
                          delay: const Duration(milliseconds: 120),
                          child: _CoupleProfileCard(person: WeddingData.groom),
                        ),
                      ],
                    )
                  else
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: EditorialReveal(
                            child: _CoupleProfileCard(
                              person: WeddingData.bride,
                            ),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(
                            top: 180,
                            left: 28,
                            right: 28,
                          ),
                          child: EditorialReveal(
                            delay: Duration(milliseconds: 140),
                            child: _AmpersandDivider(),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 56),
                            child: EditorialReveal(
                              delay: const Duration(milliseconds: 220),
                              child: _CoupleProfileCard(
                                person: WeddingData.groom,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _AmpersandDivider extends StatelessWidget {
  const _AmpersandDivider();

  @override
  Widget build(BuildContext context) {
    return Text(
      '&',
      style: WeddingTypography.script(
        color: WeddingColors.obsidian,
        fontSize: 54,
      ),
    );
  }
}

class _CoupleProfileCard extends StatelessWidget {
  const _CoupleProfileCard({required this.person});

  final CouplePerson person;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            border: Border.all(color: WeddingColors.hairlineLight, width: 1),
            borderRadius: BorderRadius.circular(WeddingRadius.card),
            color: WeddingColors.pureWhite,
            boxShadow: [
              BoxShadow(
                color: WeddingColors.obsidian.withValues(alpha: 0.06),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: MonochromePhoto(
            imageUrl: person.photoUrl,
            aspectRatio: 3 / 4,
            enableHoverZoom: true,
            borderRadius: BorderRadius.circular(WeddingRadius.control),
            placeholderLabel: person.shortName.toUpperCase(),
          ),
        ),
        const SizedBox(height: 28),
        Text(
          person.role,
          style: WeddingTypography.overline(
            color: WeddingColors.slate,
            fontSize: 10.5,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          person.fullName,
          textAlign: TextAlign.center,
          style: WeddingTypography.editorialSubheading(
            color: WeddingColors.obsidian,
            fontSize: 24,
          ),
        ),
        const SizedBox(height: 10),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Text(
            person.parentsInfo,
            textAlign: TextAlign.center,
            style: WeddingTypography.body(
              color: WeddingColors.slate,
              fontSize: 13,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        const SizedBox(height: 14),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: Text(
            person.bio,
            textAlign: TextAlign.center,
            style: WeddingTypography.body(
              color: WeddingColors.graphite,
              fontSize: 13.5,
            ),
          ),
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            border: Border.all(color: WeddingColors.hairlineLight, width: 1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            person.instagram,
            style: WeddingTypography.overline(
              color: WeddingColors.obsidian,
              fontSize: 10,
            ),
          ),
        ),
      ],
    );
  }
}
