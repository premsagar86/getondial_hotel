import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_spacing.dart';
import '../../models/hotel.dart';
import '../../providers/wishlist_provider.dart';
import 'section_title.dart';
import 'glass_card.dart';

class HotelCard extends StatelessWidget {
  final Hotel hotel;
  final bool horizontal;

  const HotelCard({super.key, required this.hotel, this.horizontal = false});

  @override
  Widget build(BuildContext context) {
    final wishlist = context.watch<WishlistProvider>();
    final wishlisted = wishlist.isWishlisted(hotel.id);

    return GlassCard(
      borderRadius: AppSpacing.radiusLg,
      padding: EdgeInsets.zero,
      onTap: () => context.go('/hotel/${hotel.id}'),
      child: horizontal ? _horizontalLayout(context, wishlisted, wishlist) : _verticalLayout(context, wishlisted, wishlist),
    );
  }

  Widget _image(BuildContext context, bool wishlisted, WishlistProvider wishlist, {double height = 190}) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(AppSpacing.radiusLg)),
          child: Image.network(hotel.coverImage, height: height, width: double.infinity, fit: BoxFit.cover),
        ),
        Positioned(
          top: 12,
          left: 12,
          child: Row(
            children: [
              if (hotel.badge.isNotEmpty) _badge(hotel.badge),
              if (hotel.discountPercent > 0) ...[
                const SizedBox(width: 6),
                _badge('${hotel.discountPercent.round()}% OFF', color: AppColors.brandRedAccent),
              ],
            ],
          ),
        ),
        Positioned(
          top: 10,
          right: 10,
          child: InkWell(
            onTap: () => wishlist.toggle(hotel),
            borderRadius: BorderRadius.circular(100),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: Colors.black.withOpacity(0.35), shape: BoxShape.circle),
              child: Icon(
                wishlisted ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                size: 17,
                color: wishlisted ? AppColors.brandRedAccent : Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _badge(String text, {Color color = AppColors.brandRed}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8)),
      child: Text(text, style: AppTextStyles.bodySm(color: Colors.white).copyWith(fontWeight: FontWeight.w700)),
    );
  }

  Widget _verticalLayout(BuildContext context, bool wishlisted, WishlistProvider wishlist) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _image(context, wishlisted, wishlist),
        Padding(
          padding: const EdgeInsets.all(16),
          child: _details(context),
        ),
      ],
    );
  }

  Widget _horizontalLayout(BuildContext context, bool wishlisted, WishlistProvider wishlist) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          width: 260,
          child: ClipRRect(
            borderRadius: const BorderRadius.horizontal(left: Radius.circular(AppSpacing.radiusLg)),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(hotel.coverImage, fit: BoxFit.cover),
                Positioned(
                  top: 12,
                  left: 12,
                  child: hotel.badge.isNotEmpty ? _badge(hotel.badge) : const SizedBox.shrink(),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: InkWell(
                    onTap: () => wishlist.toggle(hotel),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: Colors.black.withOpacity(0.35), shape: BoxShape.circle),
                      child: Icon(
                        wishlisted ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                        size: 17,
                        color: wishlisted ? AppColors.brandRedAccent : Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(child: Padding(padding: const EdgeInsets.all(18), child: _details(context, expanded: true))),
      ],
    );
  }

  Widget _details(BuildContext context, {bool expanded = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(hotel.name, style: AppTextStyles.h4(), maxLines: 1, overflow: TextOverflow.ellipsis),
        const SizedBox(height: 4),
        Row(
          children: [
            const Icon(Icons.location_on_outlined, size: 13, color: AppColors.textMuted),
            const SizedBox(width: 3),
            Expanded(
              child: Text('${hotel.area}, ${hotel.city}', style: AppTextStyles.bodySm(), overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            RatingBadge(rating: hotel.rating, compact: true),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                '${hotel.ratingLabel} · ${hotel.reviewCount} reviews',
                style: AppTextStyles.bodySm(),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        if (expanded) ...[
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: hotel.amenities.take(3).map((a) => _amenityChip(a)).toList(),
          ),
        ],
        const Spacer(),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (hotel.originalPrice != null)
                    Text(
                      '${hotel.currency}${hotel.originalPrice!.toStringAsFixed(0)}',
                      style: AppTextStyles.bodySm(color: AppColors.textMuted)
                          .copyWith(decoration: TextDecoration.lineThrough),
                    ),
                  Text('${hotel.currency}${hotel.pricePerNight.toStringAsFixed(0)}', style: AppTextStyles.price()),
                  Text('per night, taxes extra', style: AppTextStyles.bodySm()),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _amenityChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.glassFill,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Text(label, style: AppTextStyles.bodySm()),
    );
  }
}
