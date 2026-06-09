import 'package:flutter/material.dart';
import 'package:zvolta_flutter/core/constants/app_colors.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_achievement_badge.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_screen_scaffold.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_section_label.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_sparkline.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_sub_screen_header.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_surface_card.dart';

class MyImpactScreen extends StatelessWidget {
  const MyImpactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileScreenScaffold(
      respectBottomInset: true,
      body: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(
              child: ProfileSubScreenHeader(
                title: 'My Impact',
                subtitle: 'This year',
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.92,
                    children: const [
                      _ImpactStatCard(
                        icon: Icons.bolt_rounded,
                        iconBg: Color(0xFFE3F2FD),
                        iconColor: AppColors.mapPinBlueColor,
                        badge: '▲ 12%',
                        badgeColor: AppColors.mapPinBlueColor,
                        value: '506',
                        label: 'Total Charges',
                        chartColor: AppColors.mapPinBlueColor,
                        points: [0.3, 0.5, 0.4, 0.7, 0.6, 0.85, 0.75],
                      ),
                      _ImpactStatCard(
                        icon: Icons.battery_charging_full_rounded,
                        iconBg: Color(0xFFE4F4E8),
                        iconColor: AppColors.homeIconGreen,
                        badge: '▲ 8%',
                        badgeColor: AppColors.homeIconGreen,
                        value: '527.8',
                        label: 'kWh Charged',
                        chartColor: AppColors.homeIconGreen,
                        points: [0.4, 0.55, 0.5, 0.65, 0.7, 0.8, 0.9],
                      ),
                      _ImpactStatCard(
                        icon: Icons.trending_up_rounded,
                        iconBg: Color(0xFFFFF3E0),
                        iconColor: AppColors.homeRangeImpactOrange,
                        value: 'PKR 0',
                        label: 'Money Saved',
                        chartColor: AppColors.homeRangeImpactOrange,
                        points: [0.2, 0.35, 0.3, 0.4, 0.35, 0.45, 0.4],
                        fill: true,
                      ),
                      _ImpactStatCard(
                        icon: Icons.emoji_events_outlined,
                        iconBg: Color(0xFFFFF3CD),
                        iconColor: Color(0xFFE6A800),
                        badge: 'Top 5%',
                        badgeColor: Color(0xFF8B6914),
                        value: '285 kg',
                        label: 'CO₂ Reduced',
                        chartColor: AppColors.homeIconGreen,
                        valueColor: AppColors.blackColor,
                        points: [0.5, 0.55, 0.6, 0.65, 0.7, 0.78, 0.85],
                        fill: true,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // const ProfileSectionLabel(
                  //   label: 'Eco Impact',
                  //   icon: Icons.eco_outlined,
                  // ),
                  // const _EcoImpactCard(),
                  const SizedBox(height: 20),
                  const ProfileSectionLabel(
                    label: 'Achievements',
                    icon: Icons.emoji_events_outlined,
                      trailing: null,
                    // trailing: Text(
                    //   '2 / 6',
                    //   style: TextStyle(
                    //     fontSize: 12,
                    //     fontWeight: FontWeight.w700,
                    //     color: AppColors.homeIconGreen,
                    //   ),
                    // ),
                  ),
                  ProfileSurfaceCard(
                    child: Row(
                      children: [
                        for (var i = 0;
                            i < ProfileAchievements.withStatus.length;
                            i++) ...[
                          if (i > 0) const SizedBox(width: 10),
                          Expanded(
                            child: ProfileAchievementBadge(
                              achievement: ProfileAchievements.withStatus[i],
                              showStatus: true,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ]),
              ),
            ),
          ],
        ),
    );
  }
}

class _ImpactStatCard extends StatelessWidget {
  const _ImpactStatCard({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.value,
    required this.label,
    required this.chartColor,
    required this.points,
    this.badge,
    this.badgeColor,
    this.valueColor,
    this.fill = false,
  });

  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String? badge;
  final Color? badgeColor;
  final String value;
  final String label;
  final Color chartColor;
  final Color? valueColor;
  final List<double> points;
  final bool fill;

  @override
  Widget build(BuildContext context) {
    return ProfileSurfaceCard(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: iconColor),
              ),
              const Spacer(),
              if (badge != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: (badgeColor ?? iconColor).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    badge!,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: badgeColor ?? iconColor,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: valueColor ?? iconColor,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.homeSubtitleGrey,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Spacer(),
          ProfileSparkline(
            color: chartColor,
            points: points,
            fill: fill,
            height: 32,
          ),
        ],
      ),
    );
  }
}

class _EcoImpactCard extends StatelessWidget {
  const _EcoImpactCard();

  @override
  Widget build(BuildContext context) {
    return ProfileSurfaceCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 100,
            height: 100,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 100,
                  height: 100,
                  child: CircularProgressIndicator(
                    value: 0.74,
                    strokeWidth: 10,
                    backgroundColor: AppColors.shimmerGreyColor,
                    color: AppColors.homeIconGreen,
                    strokeCap: StrokeCap.round,
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      '74%',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: AppColors.blackColor,
                      ),
                    ),
                    Text(
                      'OF GOAL',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: AppColors.homeSubtitleGrey.withValues(alpha: 0.9),
                        letterSpacing: 0.4,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'ECO GOAL · 385 KG',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: AppColors.homeSubtitleGrey,
                    letterSpacing: 0.4,
                  ),
                ),
                const SizedBox(height: 6),
                const Row(
                  children: [
                    Text(
                      '14 trees planted',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.blackColor,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(
                      Icons.eco_outlined,
                      size: 16,
                      color: AppColors.homeIconGreen,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const _EcoProgressRow(
                  label: 'CO₂',
                  value: '285kg',
                  progress: 0.74,
                  color: AppColors.homeIconGreen,
                ),
                const SizedBox(height: 10),
                const _EcoProgressRow(
                  label: 'Fuel',
                  value: '410L',
                  progress: 0.85,
                  color: AppColors.homeRangeImpactOrange,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EcoProgressRow extends StatelessWidget {
  const _EcoProgressRow({
    required this.label,
    required this.value,
    required this.progress,
    required this.color,
  });

  final String label;
  final String value;
  final double progress;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.homeSubtitleGrey,
              ),
            ),
            const Spacer(),
            Text(
              value,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.blackColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 6,
            backgroundColor: AppColors.shimmerGreyColor,
            color: color,
          ),
        ),
      ],
    );
  }
}
