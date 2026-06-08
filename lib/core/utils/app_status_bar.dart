import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:zvolta_flutter/core/constants/app_colors.dart';

/// Centralized status bar and navigation bar overlay styles.
abstract final class AppStatusBar {
  static const SystemUiOverlayStyle profile = SystemUiOverlayStyle(
    statusBarColor: AppColors.homePrimaryGreen,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
    systemStatusBarContrastEnforced: false,
    systemNavigationBarColor: AppColors.whiteColor,
    systemNavigationBarIconBrightness: Brightness.dark,
  );

  static const SystemUiOverlayStyle light = SystemUiOverlayStyle(
    statusBarColor: AppColors.whiteColor,
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
    systemStatusBarContrastEnforced: false,
    systemNavigationBarColor: AppColors.whiteColor,
    systemNavigationBarIconBrightness: Brightness.dark,
  );
}

/// Applies a [SystemUiOverlayStyle] to the subtree.
class AppStatusBarScope extends StatelessWidget {
  const AppStatusBarScope({
    super.key,
    required this.style,
    required this.child,
  });

  final SystemUiOverlayStyle style;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: style,
      child: child,
    );
  }
}
