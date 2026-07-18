import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_spacing.dart';

class SectionTitle extends StatelessWidget {
  final String overline;
  final String title;
  final String? subtitle;
  final Widget? trailing;

  const SectionTitle({super.key, required this.overline, required this.title, this.subtitle, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(overline, style: AppTextStyles.overline()),
              const SizedBox(height: 8),
              Text(title, style: AppTextStyles.h1()),
              if (subtitle != null) ...[
                const SizedBox(height: 8),
                Text(subtitle!, style: AppTextStyles.bodyLg()),
              ],
            ],
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}

/// Small pill showing a numeric rating + label, e.g. "4.8 Exceptional".
class RatingBadge extends StatelessWidget {
  final double rating;
  final String? label;
  final bool compact;

  const RatingBadge({super.key, required this.rating, this.label, this.compact = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            gradient: AppColors.brandGradient,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(rating.toStringAsFixed(1), style: AppTextStyles.labelMd(color: Colors.white)),
              const SizedBox(width: 3),
              const Icon(Icons.star_rounded, size: 13, color: Colors.white),
            ],
          ),
        ),
        if (label != null && !compact) ...[
          const SizedBox(width: 8),
          Text(label!, style: AppTextStyles.bodySm(color: AppColors.textSecondary)),
        ],
      ],
    );
  }
}

/// Wraps a child with a lift + glow effect on hover — used for cards
/// throughout listing grids to satisfy "hover animations" requirement.
class AnimatedHoverCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double lift;

  const AnimatedHoverCard({super.key, required this.child, this.onTap, this.lift = 8});

  @override
  State<AnimatedHoverCard> createState() => _AnimatedHoverCardState();
}

class _AnimatedHoverCardState extends State<AnimatedHoverCard> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          transform: Matrix4.translationValues(0, _hovering ? -widget.lift : 0, 0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            boxShadow: _hovering
                ? [
                    BoxShadow(
                      color: AppColors.brandRed.withOpacity(0.28),
                      blurRadius: 32,
                      offset: const Offset(0, 18),
                    ),
                  ]
                : [],
          ),
          child: widget.child,
        ),
      ),
    );
  }
}
