import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/glass_card.dart';

class AppDownloadBanner extends StatelessWidget {
  const AppDownloadBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final pad = Responsive.pagePadding(context);
    final isMobile = Responsive.isMobile(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: pad, vertical: AppSpacing.xxxl),
      child: GlassCard(
        borderRadius: AppSpacing.radiusXl,
        glowColor: AppColors.brandRed,
        padding: const EdgeInsets.all(0),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.brandRed.withOpacity(0.25), AppColors.brandRedLight.withOpacity(0.15)],
            ),
          ),
          padding: const EdgeInsets.all(40),
          child: isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [_textBlock(), const SizedBox(height: AppSpacing.xl), _storeButtons()],
                )
              : Row(
                  children: [
                    Expanded(flex: 3, child: _textBlock()),
                    Expanded(flex: 2, child: _storeButtons()),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _textBlock() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('GET THE APP', style: AppTextStyles.overline()),
        const SizedBox(height: 8),
        Text('Book faster with the\nGetOnDial Stays app', style: AppTextStyles.h1()),
        const SizedBox(height: 10),
        Text('Exclusive app-only deals, offline itineraries, and instant booking confirmations.', style: AppTextStyles.bodyLg()),
      ],
    );
  }

  Widget _storeButtons() {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        _storeChip(Icons.apple_rounded, 'Download on the', 'App Store'),
        _storeChip(Icons.android_rounded, 'Get it on', 'Google Play'),
      ],
    );
  }

  Widget _storeChip(IconData icon, String top, String bottom) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.4),
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 26),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(top, style: AppTextStyles.bodySm(color: Colors.white70)),
              Text(bottom, style: AppTextStyles.labelLg(color: Colors.white)),
            ],
          ),
        ],
      ),
    );
  }
}
