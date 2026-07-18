import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/section_title.dart';
import '../../../data/dummy_data.dart';
import '../../../models/hotel.dart';

class LuxuryCollections extends StatelessWidget {
  const LuxuryCollections({super.key});

  @override
  Widget build(BuildContext context) {
    final pad = Responsive.pagePadding(context);
    final isMobile = Responsive.isMobile(context);
    final luxuryHotels = DummyData.hotels.where((h) => h.isLuxury).toList();

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: pad, vertical: AppSpacing.xxxl),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.background, AppColors.brandRed.withOpacity(0.08), AppColors.background],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
            overline: 'THE GETONDIAL EDIT',
            title: 'Luxury Collections',
            subtitle: 'Signature five-star properties for the discerning traveler',
          ),
          const SizedBox(height: AppSpacing.xl),
          isMobile
              ? Column(children: luxuryHotels.map((h) => Padding(padding: const EdgeInsets.only(bottom: AppSpacing.lg), child: _LuxuryTile(hotel: h))).toList())
              : Row(
                  children: luxuryHotels
                      .take(3)
                      .map((h) => Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: _LuxuryTile(hotel: h))))
                      .toList(),
                ),
        ],
      ),
    );
  }
}

class _LuxuryTile extends StatefulWidget {
  final Hotel hotel;
  const _LuxuryTile({required this.hotel});

  @override
  State<_LuxuryTile> createState() => _LuxuryTileState();
}

class _LuxuryTileState extends State<_LuxuryTile> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => context.go('/hotel/${widget.hotel.id}'),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          height: 380,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            border: Border.all(color: _hovering ? AppColors.brandRed.withOpacity(0.6) : AppColors.glassBorder),
            boxShadow: _hovering
                ? [BoxShadow(color: AppColors.brandRed.withOpacity(0.25), blurRadius: 30, offset: const Offset(0, 16))]
                : [],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(widget.hotel.coverImage, fit: BoxFit.cover),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black.withOpacity(0.88)],
                    ),
                  ),
                ),
                Positioned(
                  top: 16,
                  left: 16,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(color: AppColors.brandRed, borderRadius: BorderRadius.circular(6)),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(widget.hotel.starClass,
                          (i) => const Icon(Icons.star_rounded, size: 12, color: Colors.white)),
                    ),
                  ),
                ),
                Positioned(
                  left: 18,
                  right: 18,
                  bottom: 18,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.hotel.name, style: AppTextStyles.h3(color: Colors.white)),
                      const SizedBox(height: 4),
                      Text('${widget.hotel.city}, ${widget.hotel.country}', style: AppTextStyles.bodySm(color: Colors.white70)),
                      const SizedBox(height: 10),
                      Text('From ${widget.hotel.currency}${widget.hotel.pricePerNight.toStringAsFixed(0)}/night',
                          style: AppTextStyles.labelLg(color: AppColors.brandRed)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
