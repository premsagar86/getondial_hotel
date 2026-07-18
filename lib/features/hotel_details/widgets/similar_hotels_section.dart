import 'package:flutter/material.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/section_title.dart';
import '../../../core/widgets/hotel_card.dart';
import '../../../models/hotel.dart';
import '../../../data/dummy_data.dart';

class SimilarHotelsSection extends StatelessWidget {
  final Hotel hotel;
  const SimilarHotelsSection({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    final similar = DummyData.similarTo(hotel);
    final columns = Responsive.gridColumns(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(overline: 'YOU MIGHT ALSO LIKE', title: 'Similar Hotels Nearby'),
        const SizedBox(height: AppSpacing.lg),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: similar.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisSpacing: AppSpacing.lg,
            crossAxisSpacing: AppSpacing.lg,
            childAspectRatio: 0.72,
          ),
          itemBuilder: (context, i) => HotelCard(hotel: similar[i]),
        ),
      ],
    );
  }
}
