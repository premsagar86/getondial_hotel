import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_spacing.dart';
import '../utils/responsive.dart';
import '../../providers/wishlist_provider.dart';
import 'gradient_button.dart';

class AppNavBar extends StatelessWidget implements PreferredSizeWidget {
  final bool isScrolled;
  final bool forceOpaque;

  const AppNavBar({super.key, this.isScrolled = false, this.forceOpaque = false});

  @override
  Size get preferredSize => const Size.fromHeight(78);

  @override
  Widget build(BuildContext context) {
    final opaque = isScrolled || forceOpaque;
    final isMobile = Responsive.isMobile(context);
    final isTablet = Responsive.isTablet(context);
    final horizontalPad = Responsive.pagePadding(context);
    final currentLocation = GoRouterState.of(context).uri.path;

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: opaque ? 16 : 0, sigmaY: opaque ? 16 : 0),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          height: preferredSize.height,
          padding: EdgeInsets.symmetric(horizontal: horizontalPad),
          decoration: BoxDecoration(
            color: opaque ? AppColors.background.withOpacity(0.72) : Colors.transparent,
            border: Border(
              bottom: BorderSide(
                color: opaque ? AppColors.glassBorder : Colors.transparent,
                width: 1,
              ),
            ),
          ),
          child: Row(
            children: [
              _Logo(onTap: () => context.go('/')),
              const SizedBox(width: AppSpacing.xxl),
              if (!isMobile && !isTablet) ...[
                _NavLink('Home', () => context.go('/'), isActive: currentLocation == '/'),
                _NavLink('Search Hotels', () => context.go('/search'), isActive: currentLocation == '/search'),
                _NavLink('Wishlist', () => context.go('/wishlist'), isActive: currentLocation == '/wishlist'),
                _NavLink('Profile', () => context.go('/profile'), isActive: currentLocation == '/profile'),
              ],
              const Spacer(),
              if (!isMobile)
                _WishlistBell(onTap: () => context.go('/wishlist')),
              const SizedBox(width: AppSpacing.md),
              if (!isMobile)
                GradientButton(
                  label: 'Book Now',
                  fontSize: 14,
                  padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 13),
                  onPressed: () => context.go('/search'),
                )
              else
                _MobileMenuButton(),
            ],
          ),
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  final VoidCallback onTap;
  const _Logo({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              gradient: AppColors.brandGradient,
              borderRadius: BorderRadius.circular(11),
              boxShadow: [
                BoxShadow(color: AppColors.brandRed.withOpacity(0.4), blurRadius: 16, spreadRadius: -2),
              ],
            ),
            child: const Icon(Icons.phone_in_talk_rounded, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 10),
          RichText(
            text: TextSpan(
              style: AppTextStyles.h4(),
              children: const [
                TextSpan(text: 'GetOnDial '),
                TextSpan(text: 'Stays', style: TextStyle(color: AppColors.brandRed)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final bool isActive;
  const _NavLink(this.label, this.onTap, {this.isActive = false});

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovering = true),
        onExit: (_) => setState(() => _hovering = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 150),
                style: AppTextStyles.labelMd(
                  color: widget.isActive ? AppColors.brandRed : (_hovering ? AppColors.brandRed : AppColors.textSecondary),
                ),
                child: Text(widget.label),
              ),
              if (widget.isActive)
                Container(
                  height: 2,
                  width: 30,
                  margin: const EdgeInsets.only(top: 4),
                  decoration: BoxDecoration(
                    color: AppColors.brandRed,
                    borderRadius: BorderRadius.circular(1),
                  ),
                )
              else
                const SizedBox(height: 6),
            ],
          ),
        ),
      ),
    );
  }
}

class _WishlistBell extends StatelessWidget {
  final VoidCallback onTap;
  const _WishlistBell({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final count = context.watch<WishlistProvider>().count;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(100),
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: AppColors.glassFill,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.glassBorder),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            const Center(child: Icon(Icons.favorite_border_rounded, size: 19, color: AppColors.textSecondary)),
            if (count > 0)
              Positioned(
                top: -2,
                right: -2,
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(color: AppColors.brandRedAccent, shape: BoxShape.circle),
                  constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                  child: Text(
                    '$count',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodySm(color: Colors.white).copyWith(fontSize: 9, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _MobileMenuButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.menu_rounded, color: AppColors.textPrimary),
      onPressed: () => _openMobileMenu(context),
    );
  }

  void _openMobileMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surfaceElevated,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppSpacing.radiusXl)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg, horizontal: AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.glassBorder, borderRadius: BorderRadius.circular(4))),
              const SizedBox(height: AppSpacing.lg),
              _MobileMenuTile(icon: Icons.home_rounded, label: 'Home', route: '/'),
              _MobileMenuTile(icon: Icons.search_rounded, label: 'Search Hotels', route: '/search'),
              _MobileMenuTile(icon: Icons.favorite_rounded, label: 'Wishlist', route: '/wishlist'),
              _MobileMenuTile(icon: Icons.person_rounded, label: 'Profile', route: '/profile'),
            ],
          ),
        ),
      ),
    );
  }
}

class _MobileMenuTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String route;
  const _MobileMenuTile({required this.icon, required this.label, required this.route});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.brandRed),
      title: Text(label, style: AppTextStyles.bodyLg(color: AppColors.textPrimary)),
      onTap: () {
        Navigator.pop(context);
        context.go(route);
      },
    );
  }
}
