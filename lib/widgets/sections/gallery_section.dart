import 'package:material_ui/material_ui.dart';
import '../../data/wedding_data.dart';
import '../../theme/wedding_theme.dart';
import '../editorial_ornaments.dart';
import '../editorial_reveal.dart';
import '../luxury_decorations.dart';
import '../monochrome_photo.dart';

class GallerySection extends StatelessWidget {
  const GallerySection({super.key});

  void _openLightbox(BuildContext context, int initialIndex) {
    showDialog<void>(
      context: context,
      barrierColor: WeddingColors.obsidian.withValues(alpha: 0.94),
      builder: (context) => _GalleryLightbox(initialIndex: initialIndex),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < 650;
    final crossAxisCount = isMobile ? 2 : (width < 1024 ? 3 : 4);

    return Container(
      width: double.infinity,
      color: WeddingColors.obsidian,
      child: Stack(
        children: [
          const Positioned.fill(
            child: SubtleAmbientGlow(isDark: true),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : 64,
              vertical: isMobile ? 72 : 104,
            ),
            child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Column(
            children: [
              const EditorialReveal(
                child: EditorialSectionHeader(
                  overline: 'Potret Kenangan',
                  title: 'Monochrome Gallery',
                  subtitle:
                      'Momen-momen abadi yang terbingkai dalam nuansa hitam dan putih.',
                  isDarkBackground: true,
                ),
              ),
              SizedBox(height: isMobile ? 44 : 64),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: WeddingData.galleryPhotos.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: isMobile ? 10 : 18,
                  mainAxisSpacing: isMobile ? 10 : 18,
                  childAspectRatio: 3 / 4,
                ),
                itemBuilder: (context, index) {
                  return RepaintBoundary(
                    child: EditorialReveal(
                      delay: Duration(milliseconds: (index % 4) * 90),
                      child: MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: GestureDetector(
                          onTap: () => _openLightbox(context, index),
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: WeddingColors.pureWhite
                                    .withValues(alpha: 0.14),
                                width: 1,
                              ),
                              borderRadius:
                                  BorderRadius.circular(WeddingRadius.medium),
                            ),
                            child: MonochromePhoto(
                              imageUrl: WeddingData.galleryPhotos[index],
                              enableHoverZoom: true,
                              cacheWidth: 640,
                              borderRadius:
                                  BorderRadius.circular(WeddingRadius.badge),
                              placeholderLabel: '0${index + 1}',
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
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

class _GalleryLightbox extends StatefulWidget {
  const _GalleryLightbox({required this.initialIndex});

  final int initialIndex;

  @override
  State<_GalleryLightbox> createState() => _GalleryLightboxState();
}

class _GalleryLightboxState extends State<_GalleryLightbox> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  void _prev() {
    setState(() {
      _currentIndex = (_currentIndex - 1 + WeddingData.galleryPhotos.length) %
          WeddingData.galleryPhotos.length;
    });
  }

  void _next() {
    setState(() {
      _currentIndex = (_currentIndex + 1) % WeddingData.galleryPhotos.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final total = WeddingData.galleryPhotos.length;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(24),
      child: Stack(
        alignment: Alignment.center,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760, maxHeight: 680),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'POTRET ${_currentIndex + 1} / $total',
                      style: WeddingTypography.overline(
                        color: WeddingColors.silver,
                        fontSize: 11,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(
                        Icons.close,
                        color: WeddingColors.pureWhite,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: WeddingColors.pureWhite.withValues(alpha: 0.25),
                      ),
                      borderRadius: BorderRadius.circular(WeddingRadius.medium),
                    ),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: MonochromePhoto(
                        key: ValueKey<int>(_currentIndex),
                        imageUrl: WeddingData.galleryPhotos[_currentIndex],
                        fit: BoxFit.contain,
                        borderRadius:
                            BorderRadius.circular(WeddingRadius.badge),
                        placeholderLabel: '0${_currentIndex + 1}',
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: _prev,
                      icon: const Icon(
                        Icons.arrow_back_ios_new,
                        color: WeddingColors.pureWhite,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 24),
                    IconButton(
                      onPressed: _next,
                      icon: const Icon(
                        Icons.arrow_forward_ios,
                        color: WeddingColors.pureWhite,
                        size: 18,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

