import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/section_title.dart';
import '../../../data/dummy_data.dart';

class TrendingCities extends StatelessWidget {
  const TrendingCities({super.key});

  @override
  Widget build(BuildContext context) {
    final pad = Responsive.pagePadding(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: pad, vertical: AppSpacing.xxxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(overline: 'RIGHT NOW', title: 'Trending Cities'),
          const SizedBox(height: AppSpacing.lg),
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.md,
            children: DummyData.trendingCities.map((city) {
              return InkWell(
                onTap: () => context.go('/search'),
                borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    color: AppColors.glassFill,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                    border: Border.all(color: AppColors.glassBorder),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.trending_up_rounded, size: 15, color: AppColors.brandRed),
                      const SizedBox(width: 8),
                      Text(city, style: AppTextStyles.labelMd()),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
