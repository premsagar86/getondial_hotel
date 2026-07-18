import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../providers/search_provider.dart';

class FilterPanel extends StatelessWidget {
  const FilterPanel({super.key});

  static const _amenities = ['Free WiFi', 'Swimming Pool', 'Spa & Wellness', 'Fitness Center', 'Pet Friendly'];

  @override
  Widget build(BuildContext context) {
    final search = context.watch<SearchProvider>();

    return GlassCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Filters', style: AppTextStyles.h3()),
              TextButton(
                onPressed: search.clearFilters,
                child: Text('Clear all', style: AppTextStyles.bodySm(color: AppColors.brandRed)),
              ),
            ],
          ),
          const Divider(color: AppColors.glassBorder, height: 28),
          Text('Price per night', style: AppTextStyles.labelLg()),
          const SizedBox(height: 4),
          Text(
            '₹${search.priceRange.start.round()} — ₹${search.priceRange.end.round()}',
            style: AppTextStyles.bodySm(),
          ),
          RangeSlider(
            values: search.priceRange,
            min: 2000,
            max: 20000,
            divisions: 18,
            activeColor: AppColors.brandRed,
            inactiveColor: AppColors.glassBorder,
            labels: RangeLabels('₹${search.priceRange.start.round()}', '₹${search.priceRange.end.round()}'),
            onChanged: search.updatePriceRange,
          ),
          const SizedBox(height: 8),
          Text('Star Rating', style: AppTextStyles.labelLg()),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [3, 4, 5].map((star) {
              final selected = search.starFilters.contains(star);
              return _chip(
                label: '$star ★',
                selected: selected,
                onTap: () => search.toggleStar(star),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          Text('Guest Rating', style: AppTextStyles.labelLg()),
          Slider(
            value: search.minRating,
            min: 0,
            max: 5,
            divisions: 10,
            activeColor: AppColors.brandRed,
            inactiveColor: AppColors.glassBorder,
            label: search.minRating.toStringAsFixed(1),
            onChanged: search.updateMinRating,
          ),
          const SizedBox(height: 8),
          Text('Amenities', style: AppTextStyles.labelLg()),
          const SizedBox(height: 10),
          ..._amenities.map((a) {
            final selected = search.amenityFilters.contains(a);
            return CheckboxListTile(
              value: selected,
              onChanged: (_) => search.toggleAmenity(a),
              title: Text(a, style: AppTextStyles.bodyMd()),
              controlAffinity: ListTileControlAffinity.leading,
              activeColor: AppColors.brandRed,
              contentPadding: EdgeInsets.zero,
              dense: true,
            );
          }),
          const SizedBox(height: 8),
          SwitchListTile(
            value: search.freeCancellationOnly,
            onChanged: search.toggleFreeCancellation,
            title: Text('Free cancellation only', style: AppTextStyles.bodyMd()),
            activeColor: AppColors.brandRed,
            contentPadding: EdgeInsets.zero,
            dense: true,
          ),
        ],
      ),
    );
  }

  Widget _chip({required String label, required bool selected, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          gradient: selected ? AppColors.brandGradient : null,
          color: selected ? null : AppColors.glassFill,
          borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
          border: Border.all(color: selected ? Colors.transparent : AppColors.glassBorder),
        ),
        child: Text(label, style: AppTextStyles.labelMd(color: selected ? Colors.white : AppColors.textSecondary)),
      ),
    );
  }
}
