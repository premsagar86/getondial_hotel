import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/responsive.dart';
import '../../../models/hotel.dart';

class GallerySection extends StatefulWidget {
  final Hotel hotel;
  const GallerySection({super.key, required this.hotel});

  @override
  State<GallerySection> createState() => _GallerySectionState();
}

class _GallerySectionState extends State<GallerySection> {
  int _mainIndex = 0;

  @override
  Widget build(BuildContext context) {
    final images = widget.hotel.images;
    final isMobile = Responsive.isMobile(context);

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      child: SizedBox(
        height: isMobile ? 260 : 440,
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(images[_mainIndex], fit: BoxFit.cover, key: ValueKey(_mainIndex)),
                  Positioned(
                    left: 16,
                    bottom: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(color: Colors.black.withOpacity(0.5), borderRadius: BorderRadius.circular(8)),
                      child: Text('${_mainIndex + 1} / ${images.length}', style: AppTextStyles.bodySm(color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ),
            if (!isMobile && images.length > 1) ...[
              const SizedBox(width: 6),
              Expanded(
                flex: 1,
                child: Column(
                  children: List.generate(images.length.clamp(0, 4), (i) {
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: InkWell(
                          onTap: () => setState(() => _mainIndex = i),
                          child: Opacity(
                            opacity: _mainIndex == i ? 1 : 0.65,
                            child: Image.network(images[i], fit: BoxFit.cover, width: double.infinity),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
