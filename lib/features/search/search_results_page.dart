import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/app_navbar.dart';
import '../../core/widgets/app_footer.dart';
import '../../core/widgets/hotel_card.dart';
import '../../providers/search_provider.dart';
import 'widgets/filter_panel.dart';
import 'widgets/sort_pagination_bar.dart';
import 'widgets/map_preview.dart';

class SearchResultsPage extends StatelessWidget {
  const SearchResultsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pad = Responsive.pagePadding(context);
    final search = context.watch<SearchProvider>();
    final results = search.paginatedHotels;
    final isDesktop = Responsive.isDesktop(context) || Responsive.isTablet(context);

    return Scaffold(
      body: Column(
        children: [
          const AppNavBar(forceOpaque: true),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.fromLTRB(pad, AppSpacing.xl, pad, AppSpacing.xl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Hotels in ${search.destination}', style: AppTextStyles.h1()),
                    const SizedBox(height: 6),
                    Text(
                      '${search.filteredHotels.length} properties found · ${search.nights} night(s) · ${search.guests} guests',
                      style: AppTextStyles.bodyLg(),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    MapPreview(hotels: search.filteredHotels.take(8).toList()),
                    const SizedBox(height: AppSpacing.xl),
                    isDesktop
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(width: 300, child: const FilterPanel()),
                              const SizedBox(width: AppSpacing.xl),
                              Expanded(child: _resultsColumn(results)),
                            ],
                          )
                        : Column(
                            children: [
                              const FilterPanel(),
                              const SizedBox(height: AppSpacing.xl),
                              _resultsColumn(results),
                            ],
                          ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _resultsColumn(List results) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Align(alignment: Alignment.centerRight, child: SortBar()),
        const SizedBox(height: AppSpacing.lg),
        if (results.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 60),
            child: Center(
              child: Column(
                children: [
                  const Icon(Icons.search_off_rounded, size: 48, color: AppColors.textMuted),
                  const SizedBox(height: 12),
                  Text('No hotels match your filters', style: AppTextStyles.bodyLg()),
                ],
              ),
            ),
          )
        else
          Column(
            children: [
              for (final hotel in results)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                  child: SizedBox(height: 220, child: HotelCard(hotel: hotel, horizontal: true)),
                ),
            ],
          ),
        const SizedBox(height: AppSpacing.lg),
        if (results.isNotEmpty) const PaginationBar(),
      ],
    );
  }
}
