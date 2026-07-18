import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/section_title.dart';
import '../../../models/hotel.dart';

class AmenitiesSection extends StatelessWidget {
  final Hotel hotel;
  const AmenitiesSection({super.key, required this.hotel});

  static const _icons = {
    'Free WiFi': Icons.wifi_rounded,
    'Swimming Pool': Icons.pool_rounded,
    'Spa & Wellness': Icons.spa_rounded,
    'Fitness Center': Icons.fitness_center_rounded,
    'Airport Shuttle': Icons.airport_shuttle_rounded,
    'Restaurant': Icons.restaurant_rounded,
    'Bar / Lounge': Icons.local_bar_rounded,
    'Room Service': Icons.room_service_rounded,
    '24-Hour Front Desk': Icons.access_time_filled_rounded,
    'Valet Parking': Icons.local_parking_rounded,
    'Business Center': Icons.business_center_rounded,
    'Pet Friendly': Icons.pets_rounded,
  };

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(overline: 'WHAT THIS PLACE OFFERS', title: 'Amenities'),
        const SizedBox(height: AppSpacing.lg),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: hotel.amenities.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 4.2,
          ),
          itemBuilder: (context, i) {
            final label = hotel.amenities[i];
            return Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(color: AppColors.glassFill, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColors.glassBorder)),
                  child: Icon(_icons[label] ?? Icons.check_circle_outline_rounded, size: 18, color: AppColors.brandRed),
                ),
                const SizedBox(width: 10),
                Expanded(child: Text(label, style: AppTextStyles.bodyMd(), overflow: TextOverflow.ellipsis)),
              ],
            );
          },
        ),
      ],
    );
  }
}
