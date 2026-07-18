import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_spacing.dart';
import '../utils/responsive.dart';

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final pad = Responsive.pagePadding(context);

    final columns = [
      _FooterColumn('Company', ['About Us', 'Careers', 'Press', 'Partner with us']),
      _FooterColumn('Explore', ['Destinations', 'Luxury Stays', 'Offers', 'Trending Cities']),
      _FooterColumn('Support', ['Help Center', 'Cancellation Policy', 'Safety Info', 'Contact Us']),
      _FooterColumn('Legal', ['Terms of Service', 'Privacy Policy', 'Cookie Policy']),
    ];

    return Container(
      padding: EdgeInsets.fromLTRB(pad, AppSpacing.xxxl, pad, AppSpacing.xl),
      decoration: const BoxDecoration(
        color: AppColors.backgroundAlt,
        border: Border(top: BorderSide(color: AppColors.glassBorder)),
      ),
      child: Column(
        children: [
          isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _BrandBlock(),
                    const SizedBox(height: AppSpacing.xl),
                    for (final c in columns) Padding(padding: const EdgeInsets.only(bottom: AppSpacing.lg), child: c),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Expanded(flex: 2, child: _BrandBlock()),
                    for (final c in columns) Expanded(child: c),
                  ],
                ),
          const SizedBox(height: AppSpacing.xxl),
          const Divider(color: AppColors.glassBorder),
          const SizedBox(height: AppSpacing.lg),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            runSpacing: AppSpacing.md,
            children: [
              Text('© 2026 GetOnDial Stays. All rights reserved.', style: AppTextStyles.bodySm()),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  _SocialIcon(Icons.facebook_rounded),
                  _SocialIcon(Icons.alternate_email_rounded),
                  _SocialIcon(Icons.camera_alt_rounded),
                  _SocialIcon(Icons.play_circle_fill_rounded),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BrandBlock extends StatelessWidget {
  const _BrandBlock();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(gradient: AppColors.brandGradient, borderRadius: BorderRadius.circular(10)),
              child: const Icon(Icons.phone_in_talk_rounded, color: Colors.white, size: 18),
            ),
            const SizedBox(width: 10),
            Text('GetOnDial Stays', style: AppTextStyles.h4()),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        SizedBox(
          width: 280,
          child: Text(
            'Premium stays, transparent pricing, and a booking experience built for the modern traveler.',
            style: AppTextStyles.bodySm(),
          ),
        ),
      ],
    );
  }
}

class _FooterColumn extends StatelessWidget {
  final String title;
  final List<String> items;
  const _FooterColumn(this.title, this.items);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.labelLg()),
        const SizedBox(height: AppSpacing.md),
        for (final item in items)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(item, style: AppTextStyles.bodySm()),
          ),
      ],
    );
  }
}

class _SocialIcon extends StatelessWidget {
  final IconData icon;
  const _SocialIcon(this.icon);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: AppSpacing.sm),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.glassFill,
          border: Border.all(color: AppColors.glassBorder),
        ),
        child: Icon(icon, size: 16, color: AppColors.textSecondary),
      ),
    );
  }
}
