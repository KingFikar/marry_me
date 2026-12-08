import 'package:material_ui/material_ui.dart';
import '../theme/wedding_theme.dart';

void openExternalUrl(String url) {
  // No-op on non-web platforms; handled via clipboard feedback in caller.
}

class GoogleMapPreview extends StatelessWidget {
  const GoogleMapPreview({
    super.key,
    required this.query,
    required this.venueName,
    this.height = 190,
    this.isDark = false,
  });

  final String query;
  final String venueName;
  final double height;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final borderColor = isDark
        ? WeddingColors.pureWhite.withValues(alpha: 0.2)
        : WeddingColors.hairlineLight;
    final bgColor =
        isDark ? WeddingColors.charcoal : WeddingColors.silkIvory;
    final fgColor = isDark ? WeddingColors.silver : WeddingColors.slate;

    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(WeddingRadius.medium),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.map_outlined, size: 28, color: fgColor),
            const SizedBox(height: 8),
            Text(
              'PETA LOKASI',
              style: WeddingTypography.overline(color: fgColor, fontSize: 10),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                venueName,
                textAlign: TextAlign.center,
                style: WeddingTypography.body(color: fgColor, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

