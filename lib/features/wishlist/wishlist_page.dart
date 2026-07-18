import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/app_navbar.dart';
import '../../core/widgets/app_footer.dart';
import '../../core/widgets/glass_card.dart';
import '../../core/widgets/gradient_button.dart';
import '../../core/widgets/hotel_card.dart';
import '../../providers/wishlist_provider.dart';

class WishlistPage extends StatelessWidget {
  const WishlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlist = context.watch<WishlistProvider>();
    final hotels = wishlist.wishlistedHotels;
    final pad = Responsive.pagePadding(context);
    final columns = Responsive.gridColumns(context);

    return Scaffold(
      body: Column(
        children: [
          const AppNavBar(forceOpaque: true),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.fromLTRB(pad, AppSpacing.xl, pad, AppSpacing.xxxl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('My Wishlist', style: AppTextStyles.h1()),
                    const SizedBox(height: 6),
                    Text('${hotels.length} saved stay(s)', style: AppTextStyles.bodyLg()),
                    const SizedBox(height: AppSpacing.xl),
                    if (hotels.isEmpty)
                      GlassCard(
                        child: Column(
                          children: [
                            const Icon(Icons.favorite_border_rounded, size: 44, color: AppColors.textMuted),
                            const SizedBox(height: 14),
                            Text('Your wishlist is empty', style: AppTextStyles.h3()),
                            const SizedBox(height: 6),
                            Text('Tap the heart icon on any hotel to save it here.', style: AppTextStyles.bodyMd()),
                            const SizedBox(height: 18),
                            GradientButton(label: 'Explore Hotels', onPressed: () => context.go('/search')),
                          ],
                        ),
                      )
                    else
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
              ),
            ),
          ),
          const AppFooter(),
        ],
      ),
    );
  }
}
