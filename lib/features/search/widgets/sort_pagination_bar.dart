import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../providers/search_provider.dart';

class SortBar extends StatelessWidget {
  const SortBar({super.key});

  static const _options = {
    SortOption.recommended: 'Recommended',
    SortOption.priceLowToHigh: 'Price: Low to High',
    SortOption.priceHighToLow: 'Price: High to Low',
    SortOption.ratingHighToLow: 'Guest Rating',
    SortOption.distance: 'Distance from Center',
  };

  @override
  Widget build(BuildContext context) {
    final search = context.watch<SearchProvider>();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.glassFill,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.swap_vert_rounded, size: 18, color: AppColors.brandRed),
          const SizedBox(width: 8),
          DropdownButtonHideUnderline(
            child: DropdownButton<SortOption>(
              value: search.sortOption,
              dropdownColor: AppColors.surfaceElevated,
              style: AppTextStyles.labelMd(),
              icon: const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.textSecondary),
              items: _options.entries
                  .map((e) => DropdownMenuItem(value: e.key, child: Text(e.value)))
                  .toList(),
              onChanged: (v) {
                if (v != null) search.updateSort(v);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class PaginationBar extends StatelessWidget {
  const PaginationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final search = context.watch<SearchProvider>();
    final total = search.totalPages;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _pageButton(icon: Icons.chevron_left_rounded, onTap: search.currentPage > 1 ? () => search.goToPage(search.currentPage - 1) : null),
        for (int i = 1; i <= total; i++)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: _numberButton(i, search.currentPage == i, () => search.goToPage(i)),
          ),
        _pageButton(icon: Icons.chevron_right_rounded, onTap: search.currentPage < total ? () => search.goToPage(search.currentPage + 1) : null),
      ],
    );
  }

  Widget _pageButton({required IconData icon, VoidCallback? onTap}) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(icon, color: onTap == null ? AppColors.textMuted : AppColors.textPrimary),
    );
  }

  Widget _numberButton(int page, bool active, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 38,
        height: 38,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          gradient: active ? AppColors.brandGradient : null,
          color: active ? null : AppColors.glassFill,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: active ? Colors.transparent : AppColors.glassBorder),
        ),
        child: Text('$page', style: AppTextStyles.labelMd(color: active ? Colors.white : AppColors.textSecondary)),
      ),
    );
  }
}
