import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/section_title.dart';
import '../../../models/hotel.dart';

class PoliciesSection extends StatelessWidget {
  final Hotel hotel;
  const PoliciesSection({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(overline: 'GOOD TO KNOW', title: 'Hotel Policies'),
        const SizedBox(height: AppSpacing.lg),
        for (final policy in hotel.policies)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.check_circle_rounded, size: 18, color: AppColors.brandRed),
                const SizedBox(width: 10),
                Expanded(child: Text(policy, style: AppTextStyles.bodyMd())),
              ],
            ),
          ),
      ],
    );
  }
}
