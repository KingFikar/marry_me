import 'package:material_ui/material_ui.dart';
import '../theme/wedding_theme.dart';

class EditorialSectionHeader extends StatelessWidget {
  const EditorialSectionHeader({
    super.key,
    required this.overline,
    required this.title,
    this.subtitle,
    this.isDarkBackground = false,
  });

  final String overline;
  final String title;
  final String? subtitle;
  final bool isDarkBackground;

  @override
  Widget build(BuildContext context) {
    final titleColor =
        isDarkBackground ? WeddingColors.pureWhite : WeddingColors.obsidian;
    final overlineColor =
        isDarkBackground ? WeddingColors.silver : WeddingColors.slate;
    final lineColor = isDarkBackground
        ? WeddingColors.pureWhite.withValues(alpha: 0.25)
        : WeddingColors.obsidian.withValues(alpha: 0.2);

    return Column(
      children: [
        Text(
          overline.toUpperCase(),
          textAlign: TextAlign.center,
          style: WeddingTypography.overline(color: overlineColor),
        ),
        const SizedBox(height: 14),
        Text(
          title,
          textAlign: TextAlign.center,
          style: WeddingTypography.sectionTitle(context, color: titleColor),
        ),
        const SizedBox(height: 18),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(width: 42, height: 1, color: lineColor),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Transform.rotate(
                angle: 0.785398, // 45 deg diamond
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    border: Border.all(color: titleColor, width: 1),
                  ),
                ),
              ),
            ),
            Container(width: 42, height: 1, color: lineColor),
          ],
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 18),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: Text(
              subtitle!,
              textAlign: TextAlign.center,
              style: WeddingTypography.body(
                color: isDarkBackground
                    ? WeddingColors.silver
                    : WeddingColors.slate,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class MonogramCrest extends StatelessWidget {
  const MonogramCrest({
    super.key,
    required this.initials,
    this.size = 64,
    this.color = WeddingColors.pureWhite,
  });

  final String initials;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color.withValues(alpha: 0.55), width: 1),
      ),
      alignment: Alignment.center,
      child: Container(
        width: size - 8,
        height: size - 8,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: color.withValues(alpha: 0.25), width: 1),
        ),
        alignment: Alignment.center,
        child: Text(
          initials,
          style: TextStyle(
            fontFamily: WeddingTypography.serifDisplay,
            fontSize: size * 0.26,
            fontWeight: FontWeight.w400,
            letterSpacing: 1.5,
            color: color,
          ),
        ),
      ),
    );
  }
}

class LuxuryButton extends StatefulWidget {
  const LuxuryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isOutlined = false,
    this.isLight = false,
    this.padding = const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool isOutlined;
  final bool isLight;
  final EdgeInsetsGeometry padding;

  @override
  State<LuxuryButton> createState() => _LuxuryButtonState();
}

class _LuxuryButtonState extends State<LuxuryButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final Color bgColor;
    final Color fgColor;
    final Color borderColor;

    if (widget.isOutlined) {
      borderColor =
          widget.isLight ? WeddingColors.pureWhite : WeddingColors.obsidian;
      bgColor = _hovered
          ? borderColor
          : Colors.transparent;
      fgColor = _hovered
          ? (widget.isLight ? WeddingColors.obsidian : WeddingColors.pureWhite)
          : borderColor;
    } else {
      bgColor = widget.isLight
          ? (_hovered ? WeddingColors.silkIvory : WeddingColors.pureWhite)
          : (_hovered ? WeddingColors.graphite : WeddingColors.obsidian);
      fgColor = widget.isLight ? WeddingColors.obsidian : WeddingColors.pureWhite;
      borderColor = bgColor;
    }

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: widget.padding,
          decoration: BoxDecoration(
            color: bgColor,
            border: Border.all(color: borderColor, width: 1),
            borderRadius: BorderRadius.circular(WeddingRadius.control),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, size: 15, color: fgColor),
                const SizedBox(width: 10),
              ],
              Text(
                widget.label.toUpperCase(),
                style: TextStyle(
                  fontFamily: WeddingTypography.sansBody,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 3.0,
                  color: fgColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

