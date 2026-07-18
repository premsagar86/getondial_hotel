import 'package:flutter/widgets.dart';
import '../theme/app_spacing.dart';

enum DeviceType { mobile, tablet, desktop }

class Responsive {
  Responsive._();

  static DeviceType deviceOf(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < AppBreakpoints.mobile) return DeviceType.mobile;
    if (width < AppBreakpoints.tablet) return DeviceType.tablet;
    return DeviceType.desktop;
  }

  static bool isMobile(BuildContext context) => deviceOf(context) == DeviceType.mobile;
  static bool isTablet(BuildContext context) => deviceOf(context) == DeviceType.tablet;
  static bool isDesktop(BuildContext context) => deviceOf(context) == DeviceType.desktop;

  /// Number of grid columns for card grids at the current width.
  static int gridColumns(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < AppBreakpoints.mobile) return 1;
    if (width < AppBreakpoints.tablet) return 2;
    if (width < AppBreakpoints.desktop) return 3;
    return 4;
  }

  /// Horizontal page padding that grows with viewport size.
  static double pagePadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < AppBreakpoints.mobile) return AppSpacing.md;
    if (width < AppBreakpoints.tablet) return AppSpacing.xl;
    if (width < AppBreakpoints.desktop) return AppSpacing.xxxl;
    return 120;
  }

  /// Clamp content to a max width and center it — keeps large desktop/TV
  /// viewports from stretching line-lengths & cards too wide.
  static double contentMaxWidth(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width < 1600 ? width : 1600;
  }

  static T value<T>(BuildContext context, {required T mobile, T? tablet, required T desktop}) {
    final device = deviceOf(context);
    if (device == DeviceType.mobile) return mobile;
    if (device == DeviceType.tablet) return tablet ?? desktop;
    return desktop;
  }
}

/// Centers content and caps its width on very large screens.
class ContentBounds extends StatelessWidget {
  final Widget child;
  const ContentBounds({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: Responsive.contentMaxWidth(context)),
        child: child,
      ),
    );
  }
}
