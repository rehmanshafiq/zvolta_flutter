import 'package:flutter/material.dart';
import 'package:zvolta_flutter/core/constants/app_colors.dart';

/// Uppercase green section label with a leading icon and optional trailing
/// widget (count badge, "View all" link, etc.).
class BookingsSectionLabel extends StatelessWidget {
  const BookingsSectionLabel({
    super.key,
    required this.icon,
    required this.label,
    this.trailing,
  });

  final IconData icon;
  final String label;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 16,
          color: AppColors.homePrimaryGreen,
        ),
        const SizedBox(width: 6),
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.1,
            color: AppColors.homePrimaryGreen,
          ),
        ),
        const Spacer(),
        if (trailing != null) trailing!,
      ],
    );
  }
}

/// Small rounded pill showing a count next to a section label.
class BookingsCountBadge extends StatelessWidget {
  const BookingsCountBadge({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.bottomNavActivePillColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        '$count',
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w800,
          color: AppColors.homePrimaryGreen,
        ),
      ),
    );
  }
}

/// "View all >" style link used on the History section header.
class BookingsViewAllLink extends StatelessWidget {
  const BookingsViewAllLink({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'View all',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.homePrimaryGreen,
            ),
          ),
          SizedBox(width: 2),
          Icon(
            Icons.chevron_right_rounded,
            size: 18,
            color: AppColors.homePrimaryGreen,
          ),
        ],
      ),
    );
  }
}
