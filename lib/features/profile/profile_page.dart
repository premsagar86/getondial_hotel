import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/app_navbar.dart';
import '../../core/widgets/app_footer.dart';
import '../../core/widgets/glass_card.dart';
import '../../core/widgets/gradient_button.dart';
import '../../providers/user_provider.dart';
import '../../providers/booking_provider.dart';
import '../../models/booking.dart';
import '../../models/user.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;
    final bookings = context.watch<BookingProvider>().bookings;
    final pad = Responsive.pagePadding(context);
    final isDesktop = Responsive.isDesktop(context) || Responsive.isTablet(context);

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
                    Text('My Profile', style: AppTextStyles.h1()),
                    const SizedBox(height: AppSpacing.xl),
                    isDesktop
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(width: 320, child: _profileCard(user)),
                              const SizedBox(width: AppSpacing.xl),
                              Expanded(child: _bookingsSection(bookings)),
                            ],
                          )
                        : Column(
                            children: [
                              _profileCard(user),
                              const SizedBox(height: AppSpacing.xl),
                              _bookingsSection(bookings),
                            ],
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

  Widget _profileCard(AppUser user) {
    return GlassCard(
      glowColor: AppColors.brandRed,
      child: Column(
        children: [
          Container(
            width: 84,
            height: 84,
            decoration: BoxDecoration(gradient: AppColors.brandGradient, shape: BoxShape.circle),
            child: Center(child: Text(user.avatarInitials, style: AppTextStyles.displayMd(color: Colors.white))),
          ),
          const SizedBox(height: 16),
          Text(user.name, style: AppTextStyles.h3()),
          const SizedBox(height: 4),
          Text(user.email, style: AppTextStyles.bodySm()),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(gradient: AppColors.brandGradientSoft, borderRadius: BorderRadius.circular(AppSpacing.radiusPill)),
            child: Text(user.memberTier, style: AppTextStyles.labelMd(color: Colors.white)),
          ),
          const SizedBox(height: 20),
          const Divider(color: AppColors.glassBorder),
          const SizedBox(height: 12),
          _statRow(Icons.stars_rounded, 'Loyalty Points', '${user.loyaltyPoints}'),
          _statRow(Icons.phone_iphone_rounded, 'Phone', user.phone),
          _statRow(Icons.calendar_today_rounded, 'Member Since', user.memberSince),
          const SizedBox(height: 16),
          SizedBox(width: double.infinity, child: GradientOutlineButton(label: 'Edit Profile', icon: Icons.edit_rounded, onPressed: () {})),
        ],
      ),
    );
  }

  Widget _statRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.brandRed),
          const SizedBox(width: 10),
          Expanded(child: Text(label, style: AppTextStyles.bodyMd())),
          Text(value, style: AppTextStyles.labelMd()),
        ],
      ),
    );
  }

  Widget _bookingsSection(List<Booking> bookings) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('My Bookings', style: AppTextStyles.h2()),
        const SizedBox(height: AppSpacing.lg),
        if (bookings.isEmpty)
          GlassCard(
            child: Column(
              children: [
                const Icon(Icons.luggage_rounded, size: 40, color: AppColors.textMuted),
                const SizedBox(height: 12),
                Text('No bookings yet', style: AppTextStyles.h4()),
                const SizedBox(height: 6),
                Text('Your confirmed trips will show up here.', style: AppTextStyles.bodyMd()),
              ],
            ),
          )
        else
          for (final booking in bookings)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: GlassCard(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(booking.hotel.coverImage, width: 74, height: 74, fit: BoxFit.cover),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(booking.hotel.name, style: AppTextStyles.labelLg()),
                          const SizedBox(height: 4),
                          Text('${booking.room.name} · ${booking.nights} nights', style: AppTextStyles.bodySm()),
                          const SizedBox(height: 4),
                          Text('Code: ${booking.confirmationCode}', style: AppTextStyles.bodySm(color: AppColors.brandRed)),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(color: AppColors.success.withOpacity(0.15), borderRadius: BorderRadius.circular(8)),
                          child: Text('Upcoming', style: AppTextStyles.bodySm(color: AppColors.success)),
                        ),
                        const SizedBox(height: 8),
                        Text('${booking.hotel.currency}${booking.totalPrice.toStringAsFixed(0)}', style: AppTextStyles.labelLg()),
                      ],
                    ),
                  ],
                ),
              ),
            ),
      ],
    );
  }
}
