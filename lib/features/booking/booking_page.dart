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
import '../../providers/booking_provider.dart';

class BookingPage extends StatefulWidget {
  const BookingPage({super.key});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final _formKey = GlobalKey<FormState>();
  bool _confirmed = false;
  String? _confirmationCode;

  @override
  Widget build(BuildContext context) {
    final booking = context.watch<BookingProvider>();
    final hotel = booking.selectedHotel;
    final room = booking.selectedRoom;
    final pad = Responsive.pagePadding(context);
    final isDesktop = Responsive.isDesktop(context) || Responsive.isTablet(context);

    if (hotel == null || room == null) {
      return Scaffold(
        body: Column(
          children: [
            const AppNavBar(forceOpaque: true),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.hotel_class_outlined, size: 48, color: AppColors.textMuted),
                    const SizedBox(height: 12),
                    Text('No room selected yet', style: AppTextStyles.h3()),
                    const SizedBox(height: 6),
                    Text('Head back to search and pick a room to book.', style: AppTextStyles.bodyMd()),
                    const SizedBox(height: 20),
                    GradientButton(label: 'Browse Hotels', onPressed: () => context.go('/search')),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (_confirmed) {
      return Scaffold(
        body: Column(
          children: [
            const AppNavBar(forceOpaque: true),
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: GlassCard(
                    glowColor: AppColors.success,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(color: AppColors.success.withOpacity(0.15), shape: BoxShape.circle),
                          child: const Icon(Icons.check_rounded, color: AppColors.success, size: 36),
                        ),
                        const SizedBox(height: 18),
                        Text('Booking Confirmed!', style: AppTextStyles.h2()),
                        const SizedBox(height: 8),
                        Text('Your stay at ${hotel.name} is booked.', style: AppTextStyles.bodyMd(), textAlign: TextAlign.center),
                        const SizedBox(height: 14),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(color: AppColors.glassFill, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColors.glassBorder)),
                          child: Text('Confirmation Code: $_confirmationCode', style: AppTextStyles.labelLg(color: AppColors.brandRed)),
                        ),
                        const SizedBox(height: 24),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            GradientOutlineButton(label: 'View Profile', onPressed: () => context.go('/profile')),
                            const SizedBox(width: 12),
                            GradientButton(label: 'Back Home', onPressed: () => context.go('/')),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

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
                    Text('Confirm & Book', style: AppTextStyles.h1()),
                    const SizedBox(height: 6),
                    Text('Almost there — review your stay and complete your details.', style: AppTextStyles.bodyLg()),
                    const SizedBox(height: AppSpacing.xl),
                    isDesktop
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(flex: 3, child: _guestForm()),
                              const SizedBox(width: AppSpacing.xl),
                              Expanded(flex: 2, child: _summaryCard(booking)),
                            ],
                          )
                        : Column(
                            children: [
                              _guestForm(),
                              const SizedBox(height: AppSpacing.xl),
                              _summaryCard(booking),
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

  Widget _guestForm() {
    return GlassCard(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Guest Details', style: AppTextStyles.h3()),
            const SizedBox(height: AppSpacing.lg),
            _textField('Full Name', Icons.person_outline_rounded),
            const SizedBox(height: 14),
            _textField('Email Address', Icons.email_outlined),
            const SizedBox(height: 14),
            _textField('Phone Number', Icons.phone_outlined),
            const SizedBox(height: 14),
            _textField('Special Requests (optional)', Icons.chat_bubble_outline_rounded, required: false),
            const SizedBox(height: 20),
            Text('Payment Method', style: AppTextStyles.h4()),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _paymentOption('Credit / Debit Card', Icons.credit_card_rounded, true)),
                const SizedBox(width: 12),
                Expanded(child: _paymentOption('Pay at Hotel', Icons.hotel_rounded, false)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _textField(String label, IconData icon, {bool required = true}) {
    return TextFormField(
      style: AppTextStyles.bodyMd(color: AppColors.textPrimary),
      validator: required ? (v) => (v == null || v.isEmpty) ? 'Required' : null : null,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: AppTextStyles.bodySm(),
        prefixIcon: Icon(icon, size: 18, color: AppColors.textMuted),
      ),
    );
  }

  Widget _paymentOption(String label, IconData icon, bool selected) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      decoration: BoxDecoration(
        color: selected ? AppColors.brandRed.withOpacity(0.12) : AppColors.glassFill,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: selected ? AppColors.brandRed : AppColors.glassBorder),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 17, color: selected ? AppColors.brandRed : AppColors.textSecondary),
          const SizedBox(width: 8),
          Flexible(child: Text(label, style: AppTextStyles.bodySm(), overflow: TextOverflow.ellipsis)),
        ],
      ),
    );
  }

  Widget _summaryCard(BookingProvider booking) {
    final hotel = booking.selectedHotel!;
    final room = booking.selectedRoom!;

    return GlassCard(
      glowColor: AppColors.brandRed,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(hotel.coverImage, width: 64, height: 64, fit: BoxFit.cover),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(hotel.name, style: AppTextStyles.labelLg(), maxLines: 1, overflow: TextOverflow.ellipsis),
                    Text(room.name, style: AppTextStyles.bodySm()),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(color: AppColors.glassBorder),
          _row('Check-in', '${booking.checkIn.day}/${booking.checkIn.month}/${booking.checkIn.year}'),
          _row('Check-out', '${booking.checkOut.day}/${booking.checkOut.month}/${booking.checkOut.year}'),
          _row('Guests', '${booking.guests} guests, ${booking.roomCount} room'),
          _row('Nights', '${booking.nights}'),
          const Divider(color: AppColors.glassBorder),
          _row('Room subtotal', '${hotel.currency}${booking.roomSubtotal.toStringAsFixed(0)}'),
          _row('Taxes & fees', '${hotel.currency}${booking.taxesAndFees.toStringAsFixed(0)}'),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total', style: AppTextStyles.h4()),
              Text('${hotel.currency}${booking.total.toStringAsFixed(0)}', style: AppTextStyles.h3(color: AppColors.brandRed)),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: GradientButton(
              label: 'Confirm & Pay',
              onPressed: () {
                if (_formKey.currentState?.validate() ?? true) {
                  final result = context.read<BookingProvider>().confirmBooking();
                  setState(() {
                    _confirmed = true;
                    _confirmationCode = result.confirmationCode;
                  });
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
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
