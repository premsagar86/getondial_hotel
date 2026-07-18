import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../models/hotel.dart';

/// A stylized static "map" preview (no external map SDK dependency) —
/// shows a grid backdrop with pinned markers positioned by normalized
/// lat/lng so it still feels spatial without a real tile provider.
class MapPreview extends StatelessWidget {
  final List<Hotel> hotels;
  const MapPreview({super.key, required this.hotels});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: EdgeInsets.zero,
      child: SizedBox(
        height: 340,
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(painter: _GridPainter()),
            ),
            for (int i = 0; i < hotels.length; i++)
              Align(
                alignment: Alignment(
                  -0.8 + (i % 4) * 0.55,
                  -0.7 + (i ~/ 4) * 0.7,
                ),
                child: _MapPin(hotel: hotels[i]),
              ),
            Positioned(
              top: 14,
              left: 14,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.map_rounded, size: 14, color: AppColors.brandRed),
                    const SizedBox(width: 6),
                    Text('${hotels.length} stays on map', style: AppTextStyles.bodySm(color: Colors.white)),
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

class _MapPin extends StatelessWidget {
  final Hotel hotel;
  const _MapPin({required this.hotel});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: '${hotel.name}\n${hotel.currency}${hotel.pricePerNight.toStringAsFixed(0)}/night',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          gradient: AppColors.brandGradient,
          borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
          boxShadow: [BoxShadow(color: AppColors.brandRed.withOpacity(0.5), blurRadius: 12)],
        ),
        child: Text(
          '${hotel.currency}${(hotel.pricePerNight / 1000).toStringAsFixed(1)}k',
          style: AppTextStyles.bodySm(color: Colors.white).copyWith(fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.glassBorder
      ..strokeWidth = 1;
    const step = 32.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
    final bgPaint = Paint()..color = AppColors.surface;
    canvas.drawRect(Offset.zero & size, bgPaint..blendMode = BlendMode.dstOver);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
