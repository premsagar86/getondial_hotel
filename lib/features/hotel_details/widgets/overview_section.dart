import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/section_title.dart';
import '../../../models/hotel.dart';

class OverviewSection extends StatelessWidget {
  final Hotel hotel;
  const OverviewSection({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 14,
          runSpacing: 8,
          children: [
            Text(hotel.name, style: AppTextStyles.displayMd()),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(hotel.starClass, (i) => const Icon(Icons.star_rounded, size: 18, color: AppColors.brandRed)),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            const Icon(Icons.location_on_outlined, size: 16, color: AppColors.textMuted),
            const SizedBox(width: 4),
            Expanded(child: Text('${hotel.area}, ${hotel.city}, ${hotel.country} · ${hotel.distanceFromCenterKm} km from center', style: AppTextStyles.bodyMd())),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            RatingBadge(rating: hotel.rating),
            const SizedBox(width: 10),
            Text('${hotel.ratingLabel} · ${hotel.reviewCount} reviews', style: AppTextStyles.bodyMd()),
          ],
        ),
        const SizedBox(height: 20),
        Text(hotel.description, style: AppTextStyles.bodyLg()),
      ],
    );
  }
}
