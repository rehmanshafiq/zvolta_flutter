import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zvolta_flutter/core/constants/app_colors.dart';

class ProfileSubScreenHeader extends StatelessWidget {
  const ProfileSubScreenHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onBack,
  });

  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF007A45),
            AppColors.homePrimaryGreen,
          ],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 22),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _HeaderIconButton(
              icon: Icons.arrow_back_ios_new_rounded,
              onTap: onBack ?? () => context.pop(),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppColors.whiteColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.whiteColor.withValues(alpha: 0.85),
                    ),
                  ),
                ],
              ),
            ),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}

class ProfileHeaderIconButton extends StatelessWidget {
  const ProfileHeaderIconButton({
    super.key,
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return _HeaderIconButton(icon: icon, onTap: onTap);
  }
}

class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.whiteColor.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          size: 18,
          color: AppColors.whiteColor,
        ),
      ),
    );
  }
}
