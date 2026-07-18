import 'package:flutter/material.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/section_title.dart';
import '../../../core/widgets/hotel_card.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../data/dummy_data.dart';
import 'package:go_router/go_router.dart';

class RecommendedHotels extends StatelessWidget {
  const RecommendedHotels({super.key});

  @override
  Widget build(BuildContext context) {
    final pad = Responsive.pagePadding(context);
    final columns = Responsive.gridColumns(context);
    final hotels = DummyData.hotels.take(4).toList();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: pad, vertical: AppSpacing.xxxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(
            overline: 'CURATED FOR YOU',
            title: 'Recommended Hotels',
            subtitle: 'Based on trending searches this week',
            trailing: GradientOutlineButton(label: 'View All', icon: Icons.arrow_forward_rounded, onPressed: () => context.go('/search')),
          ),
          const SizedBox(height: AppSpacing.xl),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: hotels.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              mainAxisSpacing: AppSpacing.lg,
              crossAxisSpacing: AppSpacing.lg,
              childAspectRatio: 0.72,
            ),
            itemBuilder: (context, i) => HotelCard(hotel: hotels[i]),
          ),
        ],
      ),
    );
  }
}
