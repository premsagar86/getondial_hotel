import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/section_title.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../data/dummy_data.dart';

class ExclusiveOffers extends StatelessWidget {
  const ExclusiveOffers({super.key});

  @override
  Widget build(BuildContext context) {
    final pad = Responsive.pagePadding(context);
    final isMobile = Responsive.isMobile(context);

    return Container(
      color: AppColors.backgroundAlt,
      padding: EdgeInsets.symmetric(horizontal: pad, vertical: AppSpacing.xxxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
            overline: 'DEALS OF THE WEEK',
            title: 'Exclusive Offers',
            subtitle: 'Limited-time savings on premium stays',
          ),
          const SizedBox(height: AppSpacing.xl),
          SizedBox(
            height: 280,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: DummyData.offers.length,
              separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.lg),
              itemBuilder: (context, i) {
                final offer = DummyData.offers[i];
                return SizedBox(
                  width: isMobile ? 280 : 380,
                  child: GlassCard(
                    padding: EdgeInsets.zero,
                    glowColor: AppColors.brandRedAccent,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                          child: Image.network(offer.image, fit: BoxFit.cover),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Colors.transparent, Colors.black.withOpacity(0.85)],
                            ),
                          ),
                        ),
                        Positioned(
                          top: 16,
                          left: 16,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(gradient: AppColors.brandGradientSoft, borderRadius: BorderRadius.circular(8)),
                            child: Text(offer.discountLabel, style: AppTextStyles.labelMd(color: Colors.white)),
                          ),
                        ),
                        Positioned(
                          left: 18,
                          right: 18,
                          bottom: 18,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(offer.title, style: AppTextStyles.h3(color: Colors.white)),
                              const SizedBox(height: 4),
                              Text(offer.subtitle, style: AppTextStyles.bodySm(color: Colors.white70)),
                              const SizedBox(height: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.white54),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text('CODE: ${offer.code}', style: AppTextStyles.bodySm(color: Colors.white)),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
