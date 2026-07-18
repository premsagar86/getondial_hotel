import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../core/widgets/section_title.dart';
import '../../../models/hotel.dart';
import '../../../models/room.dart';
import '../../../providers/booking_provider.dart';
import '../../../providers/search_provider.dart';

class RoomsSection extends StatelessWidget {
  final Hotel hotel;

  const RoomsSection({
    super.key,
    required this.hotel,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(
          overline: 'CHOOSE YOUR STAY',
          title: 'Available Rooms',
        ),
        const SizedBox(height: AppSpacing.lg),

        for (final room in hotel.rooms)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.lg),
            child: GlassCard(
              padding: EdgeInsets.zero,
              child: isMobile
                  ? Column(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(AppSpacing.radiusLg),
                          ),
                          child: Image.network(
                            room.image,
                            height: 160,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: _roomInfo(context, room),
                        ),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(
                          width: 220,
                          child: ClipRRect(
                            borderRadius: const BorderRadius.horizontal(
                              left: Radius.circular(AppSpacing.radiusLg),
                            ),
                            child: Image.network(
                              room.image,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(18),
                            child: _roomInfo(context, room),
                          ),
                        ),
                      ],
                    ),
            ),
          ),
      ],
    );
  }

  Widget _roomInfo(BuildContext context, Room room) {
    final search = context.read<SearchProvider>();
    final booking = context.read<BookingProvider>();

    final originalPrice = room.originalPrice;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          room.name,
          style: AppTextStyles.h4(),
        ),
        const SizedBox(height: 6),

        Wrap(
          spacing: 14,
          runSpacing: 6,
          children: [
            _infoChip(Icons.bed_rounded, room.bedType),
            _infoChip(Icons.people_alt_rounded,
                'Sleeps ${room.maxOccupancy}'),
            _infoChip(
              Icons.square_foot_rounded,
              '${room.sizeSqm.toStringAsFixed(0)} m²',
            ),
          ],
        ),

        const SizedBox(height: 10),

        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final inc in room.inclusions)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  inc,
                  style: AppTextStyles.bodySm(
                    color: AppColors.success,
                  ),
                ),
              ),
          ],
        ),

        const SizedBox(height: 4),

        if (room.roomsLeft <= 3)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              'Only ${room.roomsLeft} rooms left at this price!',
              style: AppTextStyles.bodySm(
                color: AppColors.error,
              ),
            ),
          ),

        const SizedBox(height: 12),

        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (originalPrice != null)
                  Text(
                    '${hotel.currency}${originalPrice.toStringAsFixed(0)}',
                    style: AppTextStyles.bodySm(
                      color: AppColors.textMuted,
                    ).copyWith(
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),

                Text(
                  '${hotel.currency}${room.pricePerNight.toStringAsFixed(0)}',
                  style: AppTextStyles.price(),
                ),

                Text(
                  'per night',
                  style: AppTextStyles.bodySm(),
                ),
              ],
            ),

            const Spacer(),

            GradientButton(
              label: 'Book Now',
              fontSize: 13,
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 12,
              ),
              onPressed: () {
                booking.startBooking(
                  hotel: hotel,
                  room: room,
                  checkIn: search.checkIn,
                  checkOut: search.checkOut,
                  guests: search.guests,
                  roomCount: search.rooms,
                );

                context.go('/booking');
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _infoChip(IconData icon, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 14,
          color: AppColors.textMuted,
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: AppTextStyles.bodySm(),
        ),
      ],
    );
  }
}