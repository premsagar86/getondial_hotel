import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../providers/search_provider.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final pad = Responsive.pagePadding(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(pad, isMobile ? 140 : 190, pad, isMobile ? 60 : 100),
      decoration: const BoxDecoration(color: AppColors.background),
      child: Stack(
        children: [
          Positioned(top: -100, left: -80, child: _glowOrb(AppColors.brandRed, 320)),
          Positioned(top: 40, right: -60, child: _glowOrb(AppColors.brandRedLight, 260)),
          Positioned(bottom: -140, left: 120, child: _glowOrb(AppColors.brandRedDark, 300)),
          Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.glassFill,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                  border: Border.all(color: AppColors.glassBorder),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.auto_awesome_rounded, size: 14, color: AppColors.brandRedLight),
                    const SizedBox(width: 8),
                    Text('Trusted by 2M+ travelers worldwide', style: AppTextStyles.labelMd()),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Text(
                'Find your next stay,\nbeautifully simple.',
                textAlign: TextAlign.center,
                style: (isMobile ? AppTextStyles.displayMd() : AppTextStyles.displayXl()),
              ),
              const SizedBox(height: AppSpacing.md),
              SizedBox(
                width: 560,
                child: Text(
                  'Search thousands of hand-picked hotels with transparent pricing, instant confirmation, and zero hidden fees.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyLg(),
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
              const _SearchPanel(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _glowOrb(Color color, double size) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(shape: BoxShape.circle, gradient: AppColors.glow(color, opacity: 0.45)),
      ),
    );
  }
}

class _SearchPanel extends StatelessWidget {
  const _SearchPanel();

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final search = context.watch<SearchProvider>();

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 980),
      child: GlassCard(
        borderRadius: AppSpacing.radiusXl,
        glowColor: AppColors.brandRed,
        padding: const EdgeInsets.all(20),
        child: isMobile
            ? Column(
                children: [
                  _destinationField(context, search),
                  const SizedBox(height: 12),
                  _dateField(context, search),
                  const SizedBox(height: 12),
                  _guestsField(context, search),
                  const SizedBox(height: 16),
                  SizedBox(width: double.infinity, child: GradientButton(label: 'Search Hotels', icon: Icons.search_rounded, onPressed: () => context.go('/search'))),
                ],
              )
            : IntrinsicHeight(
                child: Row(
                  children: [
                    Expanded(flex: 3, child: _destinationField(context, search)),
                    const SizedBox(width: 12),
                    Expanded(flex: 3, child: _dateField(context, search)),
                    const SizedBox(width: 12),
                    Expanded(flex: 2, child: _guestsField(context, search)),
                    const SizedBox(width: 12),
                    GradientButton(label: 'Search', icon: Icons.search_rounded, onPressed: () => context.go('/search')),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _fieldShell(String label, IconData icon, Widget child) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.brandRed),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(label, style: AppTextStyles.bodySm()),
                child,
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _destinationField(BuildContext context, SearchProvider search) {
    return _fieldShell(
      'Destination',
      Icons.location_city_rounded,
      TextFormField(
        initialValue: search.destination,
        style: AppTextStyles.labelLg(),
        decoration: const InputDecoration(border: InputBorder.none, isDense: true, contentPadding: EdgeInsets.zero, hintText: 'Where to?'),
        onChanged: search.updateDestination,
      ),
    );
  }

  Widget _dateField(BuildContext context, SearchProvider search) {
    final fmt = '${search.checkIn.day}/${search.checkIn.month} - ${search.checkOut.day}/${search.checkOut.month}';
    return InkWell(
      onTap: () async {
        final range = await showDateRangePicker(
          context: context,
          firstDate: DateTime.now(),
          lastDate: DateTime.now().add(const Duration(days: 365)),
          initialDateRange: DateTimeRange(start: search.checkIn, end: search.checkOut),
        );
        if (range != null) search.updateDates(range.start, range.end);
      },
      child: _fieldShell('Check-in — Check-out', Icons.calendar_month_rounded, Text(fmt, style: AppTextStyles.labelLg())),
    );
  }

  Widget _guestsField(BuildContext context, SearchProvider search) {
    return InkWell(
      onTap: () {
        search.updateGuestsRooms(search.guests == 4 ? 1 : search.guests + 1, search.rooms);
      },
      child: _fieldShell('Guests & Rooms', Icons.people_alt_rounded, Text('${search.guests} Guests, ${search.rooms} Room', style: AppTextStyles.labelLg())),
    );
  }
}
