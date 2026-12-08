import 'package:material_ui/material_ui.dart';
import '../theme/wedding_theme.dart';

class MonochromePhoto extends StatefulWidget {
  const MonochromePhoto({
    super.key,
    required this.imageUrl,
    this.aspectRatio,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.enableHoverZoom = false,
    this.darkOverlayOpacity = 0.0,
    this.borderRadius = BorderRadius.zero,
    this.placeholderLabel = 'A & R',
    this.isMonochrome = false,
    this.cacheWidth = 960,
  });

  final String imageUrl;
  final double? aspectRatio;
  final double? width;
  final double? height;
  final BoxFit fit;
  final bool enableHoverZoom;
  final double darkOverlayOpacity;
  final BorderRadius borderRadius;
  final String placeholderLabel;
  final bool isMonochrome;
  final int? cacheWidth;

  @override
  State<MonochromePhoto> createState() => _MonochromePhotoState();
}

class _MonochromePhotoState extends State<MonochromePhoto> {
  bool _isHovered = false;

  Widget _buildImage() {
    final isNetwork = widget.imageUrl.startsWith('http://') ||
        widget.imageUrl.startsWith('https://');

    if (isNetwork) {
      return Image.network(
        widget.imageUrl,
        fit: widget.fit,
        cacheWidth: widget.cacheWidth,
        filterQuality: FilterQuality.medium,
        gaplessPlayback: true,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return _EditorialPlaceholder(
            label: widget.placeholderLabel,
            isLoading: true,
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return _EditorialPlaceholder(
            label: widget.placeholderLabel,
            isLoading: false,
          );
        },
      );
    }

    return Image.asset(
      widget.imageUrl,
      fit: widget.fit,
      cacheWidth: widget.cacheWidth,
      filterQuality: FilterQuality.medium,
      gaplessPlayback: true,
      errorBuilder: (context, error, stackTrace) {
        return _EditorialPlaceholder(
          label: widget.placeholderLabel,
          isLoading: false,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget content = ClipRRect(
      borderRadius: widget.borderRadius,
      child: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedScale(
            scale: (widget.enableHoverZoom && _isHovered) ? 1.04 : 1.0,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOutCubic,
            child: widget.isMonochrome
                ? ColorFiltered(
                    colorFilter: editorialGrayscaleFilter,
                    child: _buildImage(),
                  )
                : _buildImage(),
          ),
          if (widget.darkOverlayOpacity > 0)
            IgnorePointer(
              child: Container(
                color: WeddingColors.obsidian.withValues(
                  alpha: widget.darkOverlayOpacity,
                ),
              ),
            ),
        ],
      ),
    );

    if (widget.enableHoverZoom) {
      content = MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: content,
      );
    }

    if (widget.aspectRatio != null) {
      return AspectRatio(
        aspectRatio: widget.aspectRatio!,
        child: content,
      );
    }

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: content,
    );
  }
}

class _EditorialPlaceholder extends StatelessWidget {
  const _EditorialPlaceholder({
    required this.label,
    required this.isLoading,
  });

  final String label;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1A1A1A),
            Color(0xFF0D0D0D),
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: WeddingColors.pureWhite.withValues(alpha: 0.14),
                    width: 1,
                  ),
                ),
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: WeddingTypography.editorialSubheading(
                    color: WeddingColors.pureWhite.withValues(alpha: 0.55),
                    fontSize: 22,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  isLoading ? 'MEMUAT POTRET' : 'POTRET MONOKROM',
                  style: WeddingTypography.overline(
                    color: WeddingColors.pureWhite.withValues(alpha: 0.35),
                    fontSize: 9,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

