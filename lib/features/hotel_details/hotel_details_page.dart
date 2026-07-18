import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/app_navbar.dart';
import '../../core/widgets/app_footer.dart';
import '../../data/dummy_data.dart';
import '../../models/hotel.dart';
import 'widgets/gallery_section.dart';
import 'widgets/overview_section.dart';
import 'widgets/amenities_section.dart';
import 'widgets/rooms_section.dart';
import 'widgets/reviews_section.dart';
import 'widgets/policies_section.dart';
import 'widgets/booking_card.dart';
import 'widgets/similar_hotels_section.dart';

class HotelDetailsPage extends StatelessWidget {
  final String hotelId;
  const HotelDetailsPage({super.key, required this.hotelId});

  @override
  Widget build(BuildContext context) {
    final hotel = DummyData.hotelById(hotelId);
    final pad = Responsive.pagePadding(context);
    final isDesktop = Responsive.isDesktop(context) || Responsive.isTablet(context);

    return Scaffold(
      body: Column(
        children: [
          const AppNavBar(forceOpaque: true),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(pad, AppSpacing.xl, pad, 0),
                    child: GallerySection(hotel: hotel),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(pad, AppSpacing.xxl, pad, AppSpacing.xxxl),
                    child: isDesktop
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(flex: 2, child: _mainColumn(hotel)),
                              const SizedBox(width: AppSpacing.xl),
                              SizedBox(
                                width: 340,
                                child: Padding(
                                  padding: const EdgeInsets.only(top: 0),
                                  child: StickyBookingCard(hotel: hotel),
                                ),
                              ),
                            ],
                          )
                        : Column(
                            children: [
                              StickyBookingCard(hotel: hotel),
                              const SizedBox(height: AppSpacing.xxl),
                              _mainColumn(hotel),
                            ],
                          ),
                  ),
                  const AppFooter(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _mainColumn(Hotel hotel) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        OverviewSection(hotel: hotel),
        const SizedBox(height: AppSpacing.xxxl),
        const Divider(color: AppColors.glassBorder),
        const SizedBox(height: AppSpacing.xxl),
        AmenitiesSection(hotel: hotel),
        const SizedBox(height: AppSpacing.xxxl),
        RoomsSection(hotel: hotel),
        const SizedBox(height: AppSpacing.xxxl),
        ReviewsSection(hotel: hotel),
        const SizedBox(height: AppSpacing.xxxl),
        PoliciesSection(hotel: hotel),
        const SizedBox(height: AppSpacing.xxxl),
        SimilarHotelsSection(hotel: hotel),
      ],
    );
  }
}
