import 'package:flutter/material.dart';
import 'package:zvolta_flutter/core/constants/app_colors.dart';

class ProfileAchievementData {
  const ProfileAchievementData({
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
    this.progress,
    this.isUnlocked = true,
    this.unlockColor,
  });

  final String label;
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;
  final double? progress;
  final bool isUnlocked;
  final Color? unlockColor;
}

class ProfileAchievementBadge extends StatelessWidget {
  const ProfileAchievementBadge({
    super.key,
    required this.achievement,
    this.showStatus = false,
  });

  final ProfileAchievementData achievement;
  final bool showStatus;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: achievement.backgroundColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            achievement.icon,
            color: achievement.iconColor,
            size: 26,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          achievement.label,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: AppColors.blackColor,
          ),
        ),
        if (showStatus) ...[
          const SizedBox(height: 8),
          _AchievementStatus(achievement: achievement),
        ],
      ],
    );
  }
}

class _AchievementStatus extends StatelessWidget {
  const _AchievementStatus({required this.achievement});

  final ProfileAchievementData achievement;

  @override
  Widget build(BuildContext context) {
    if (achievement.isUnlocked) {
      final color = achievement.unlockColor ?? achievement.iconColor;
      return Column(
        children: [
          Container(
            height: 4,
            width: double.infinity,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'UNLOCKED',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w700,
              color: color,
              letterSpacing: 0.4,
            ),
          ),
        ],
      );
    }

    final progress = achievement.progress ?? 0;
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(2),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 4,
            backgroundColor: AppColors.shimmerGreyColor,
            color: achievement.iconColor,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '${(progress * 100).round()}%',
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: AppColors.homeSubtitleGrey,
          ),
        ),
      ],
    );
  }
}

class ProfileAchievements {
  ProfileAchievements._();

  static const earlyAdopter = ProfileAchievementData(
    label: 'Early Adopter',
    icon: Icons.emoji_events_outlined,
    backgroundColor: Color(0xFFFFF3CD),
    iconColor: Color(0xFFE6A800),
    unlockColor: AppColors.homeRangeImpactOrange,
  );

  static const ecoWarrior = ProfileAchievementData(
    label: 'Eco Warrior',
    icon: Icons.eco_outlined,
    backgroundColor: Color(0xFFE4F4E8),
    iconColor: AppColors.homeIconGreen,
    unlockColor: AppColors.homeIconGreen,
  );

  static const roadTripper = ProfileAchievementData(
    label: 'Road Tripper',
    icon: Icons.directions_car_outlined,
    backgroundColor: Color(0xFFE8EEF3),
    iconColor: Color(0xFF6B8CAE),
    progress: 0.62,
    isUnlocked: false,
  );

  static List<ProfileAchievementData> get preview => [
        earlyAdopter,
        ecoWarrior,
        roadTripper,
      ];

  static List<ProfileAchievementData> get withStatus => [
        earlyAdopter,
        ecoWarrior,
        roadTripper,
      ];
}
