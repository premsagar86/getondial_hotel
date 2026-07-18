import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/section_title.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../models/hotel.dart';

class ReviewsSection extends StatelessWidget {
  final Hotel hotel;
  const ReviewsSection({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(
          overline: 'GUEST FEEDBACK',
          title: 'Reviews',
          trailing: RatingBadge(rating: hotel.rating, label: hotel.ratingLabel),
        ),
        const SizedBox(height: AppSpacing.lg),
        for (final review in hotel.reviews)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: AppColors.brandRed.withOpacity(0.3),
                        child: Text(review.authorInitials, style: AppTextStyles.labelMd(color: Colors.white)),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(review.authorName, style: AppTextStyles.labelMd()),
                            Text('${review.tripType} · ${review.date}', style: AppTextStyles.bodySm()),
                          ],
                        ),
                      ),
                      RatingBadge(rating: review.rating, compact: true),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(review.title, style: AppTextStyles.h4()),
                  const SizedBox(height: 6),
                  Text(review.comment, style: AppTextStyles.bodyMd()),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.thumb_up_alt_outlined, size: 14, color: AppColors.textMuted),
                      const SizedBox(width: 6),
                      Text('${review.helpfulCount} found this helpful', style: AppTextStyles.bodySm()),
                    ],
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
