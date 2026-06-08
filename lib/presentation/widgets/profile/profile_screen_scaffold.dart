import 'package:flutter/material.dart';
import 'package:zvolta_flutter/core/constants/app_colors.dart';
import 'package:zvolta_flutter/core/utils/app_status_bar.dart';

/// Profile screens scaffold with green status bar area and optional overlay style.
class ProfileScreenScaffold extends StatelessWidget {
  const ProfileScreenScaffold({
    super.key,
    required this.body,
    this.applyStatusBarStyle = true,
    this.respectBottomInset = false,
  });

  final Widget body;
  final bool applyStatusBarStyle;
  final bool respectBottomInset;

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;

    Widget content = body;
    if (respectBottomInset) {
      content = SafeArea(top: false, child: body);
    }

    final scaffold = Scaffold(
      backgroundColor: AppColors.homeBackground,
      body: Column(
        children: [
          ColoredBox(
            color: AppColors.homePrimaryGreen,
            child: SizedBox(height: topInset),
          ),
          Expanded(child: content),
        ],
      ),
    );

    if (!applyStatusBarStyle) return scaffold;

    return AppStatusBarScope(
      style: AppStatusBar.profile,
      child: scaffold,
    );
  }
}
