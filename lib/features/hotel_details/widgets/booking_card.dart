import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../models/hotel.dart';
import '../../../providers/booking_provider.dart';
import '../../../providers/search_provider.dart';

class StickyBookingCard extends StatelessWidget {
  final Hotel hotel;
  const StickyBookingCard({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    final search = context.watch<SearchProvider>();
    final cheapestRoom = hotel.rooms.isNotEmpty ? hotel.rooms.first : null;

    return GlassCard(
      glowColor: AppColors.brandRed,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (hotel.originalPrice != null)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Text('${hotel.currency}${hotel.originalPrice!.toStringAsFixed(0)}',
                      style: AppTextStyles.bodyMd(color: AppColors.textMuted).copyWith(decoration: TextDecoration.lineThrough)),
                ),
              Text('${hotel.currency}${hotel.pricePerNight.toStringAsFixed(0)}', style: AppTextStyles.displayMd()),
            ],
          ),
          Text('per night, taxes & fees extra', style: AppTextStyles.bodySm()),
          const SizedBox(height: 18),
          const Divider(color: AppColors.glassBorder),
          const SizedBox(height: 10),
          _row('Check-in', '${search.checkIn.day}/${search.checkIn.month}/${search.checkIn.year}'),
          _row('Check-out', '${search.checkOut.day}/${search.checkOut.month}/${search.checkOut.year}'),
          _row('Guests', '${search.guests} guests, ${search.rooms} room'),
          _row('Nights', '${search.nights}'),
          const SizedBox(height: 10),
          const Divider(color: AppColors.glassBorder),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: GradientButton(
              label: 'Reserve Now',
              onPressed: cheapestRoom == null
                  ? null
                  : () {
                      context.read<BookingProvider>().startBooking(
                            hotel: hotel,
                            room: cheapestRoom,
                            checkIn: search.checkIn,
                            checkOut: search.checkOut,
                            guests: search.guests,
                            roomCount: search.rooms,
                          );
                      context.go('/booking');
                    },
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.verified_rounded, size: 14, color: AppColors.success),
              const SizedBox(width: 6),
              Text('Free cancellation available', style: AppTextStyles.bodySm(color: AppColors.success)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.bodyMd()),
          Text(value, style: AppTextStyles.labelMd()),
        ],
      ),
    );
  }
}
