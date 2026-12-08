import 'package:material_ui/material_ui.dart';
import '../../data/wedding_data.dart';
import '../../theme/wedding_theme.dart';
import '../editorial_ornaments.dart';
import '../editorial_reveal.dart';
import '../monochrome_photo.dart';

class StorySection extends StatelessWidget {
  const StorySection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < 780;

    return Container(
      width: double.infinity,
      color: WeddingColors.silkIvory,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 64,
        vertical: isMobile ? 72 : 104,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1020),
          child: Column(
            children: [
              const EditorialReveal(
                child: EditorialSectionHeader(
                  overline: 'Kisah Perjalanan',
                  title: 'Our Love Story',
                  subtitle:
                      'Setiap pertemuan memiliki waktunya sendiri. Inilah potongan kenangan yang membawa kami hingga ke hari ini.',
                ),
              ),
              SizedBox(height: isMobile ? 48 : 72),
              for (int i = 0; i < WeddingData.storyMilestones.length; i++) ...[
                EditorialReveal(
                  delay: Duration(milliseconds: i * 90),
                  child: _StoryRow(
                    milestone: WeddingData.storyMilestones[i],
                    imageOnLeft: i.isEven,
                    isMobile: isMobile,
                  ),
                ),
                if (i < WeddingData.storyMilestones.length - 1)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: isMobile ? 28 : 42),
                    child: Column(
                      children: [
                        Container(
                          width: 1,
                          height: 18,
                          color: WeddingColors.obsidian.withValues(alpha: 0.22),
                        ),
                        const SizedBox(height: 6),
                        Transform.rotate(
                          angle: 0.785398,
                          child: Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: WeddingColors.obsidian
                                    .withValues(alpha: 0.45),
                                width: 1,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          width: 1,
                          height: 18,
                          color: WeddingColors.obsidian.withValues(alpha: 0.22),
                        ),
                      ],
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _StoryRow extends StatelessWidget {
  const _StoryRow({
    required this.milestone,
    required this.imageOnLeft,
    required this.isMobile,
  });

  final StoryMilestone milestone;
  final bool imageOnLeft;
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    final imageWidget = Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: WeddingColors.pureWhite,
        borderRadius: BorderRadius.circular(WeddingRadius.card),
        boxShadow: [
          BoxShadow(
            color: WeddingColors.obsidian.withValues(alpha: 0.06),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: MonochromePhoto(
        imageUrl: milestone.photoUrl,
        aspectRatio: 4 / 3,
        enableHoverZoom: true,
        borderRadius: BorderRadius.circular(WeddingRadius.control),
        placeholderLabel: milestone.year,
      ),
    );

    final textWidget = Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 4 : 28,
        vertical: isMobile ? 20 : 12,
      ),
      child: Column(
        crossAxisAlignment:
            isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              border: Border.all(color: WeddingColors.obsidian, width: 1),
              borderRadius: BorderRadius.circular(WeddingRadius.badge),
            ),
            child: Text(
              milestone.year,
              style: WeddingTypography.overline(
                color: WeddingColors.obsidian,
                fontSize: 11,
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            milestone.title,
            textAlign: isMobile ? TextAlign.center : TextAlign.start,
            style: WeddingTypography.editorialSubheading(
              color: WeddingColors.obsidian,
              fontSize: 26,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            milestone.description,
            textAlign: isMobile ? TextAlign.center : TextAlign.start,
            style: WeddingTypography.body(
              color: WeddingColors.graphite,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );

    if (isMobile) {
      return Column(
        children: [
          imageWidget,
          textWidget,
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: imageOnLeft
          ? [
              Expanded(flex: 5, child: imageWidget),
              const SizedBox(width: 40),
              Expanded(flex: 6, child: textWidget),
            ]
          : [
              Expanded(flex: 6, child: textWidget),
              const SizedBox(width: 40),
              Expanded(flex: 5, child: imageWidget),
            ],
    );
  }
}

