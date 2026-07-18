import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/section_title.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../data/dummy_data.dart';

class TestimonialsSection extends StatelessWidget {
  const TestimonialsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final pad = Responsive.pagePadding(context);
    final columns = Responsive.value(context, mobile: 1, tablet: 2, desktop: 4);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: pad, vertical: AppSpacing.xxxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(overline: 'TRAVELER STORIES', title: 'What Our Guests Say'),
          const SizedBox(height: AppSpacing.xl),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: DummyData.testimonials.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              mainAxisSpacing: AppSpacing.lg,
              crossAxisSpacing: AppSpacing.lg,
              childAspectRatio: columns == 1 ? 2.4 : 0.95,
            ),
            itemBuilder: (context, i) {
              final t = DummyData.testimonials[i];
              return GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: List.generate(5, (s) => Icon(
                            s < t.rating.round() ? Icons.star_rounded : Icons.star_border_rounded,
                            size: 16,
                            color: AppColors.brandRed,
                          )),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: Text('"${t.quote}"', style: AppTextStyles.bodyMd(), maxLines: 5, overflow: TextOverflow.ellipsis),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 18,
                          backgroundColor: AppColors.brandRed.withOpacity(0.3),
                          child: Text(t.avatarInitials, style: AppTextStyles.labelMd(color: Colors.white)),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(t.name, style: AppTextStyles.labelMd()),
                            Text(t.location, style: AppTextStyles.bodySm()),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
