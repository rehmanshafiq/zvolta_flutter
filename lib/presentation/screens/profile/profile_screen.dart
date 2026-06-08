import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zvolta_flutter/core/constants/app_colors.dart';
import 'package:zvolta_flutter/core/constants/route_constants.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_account_tile.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_screen_scaffold.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_achievement_badge.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_header.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_section_label.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_surface_card.dart';

/// Profile tab — account hub with navigation to sub-screens.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileScreenScaffold(
      applyStatusBarStyle: false,
      body: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            const SliverToBoxAdapter(
              child: ProfileHeader(
                username: 'driver-2',
                email: 'friver2@gmail.com',
                memberSince: 'Member since Mar 2024',
                totalCharges: '506',
                energyUsedKwh: '527 kWh',
                co2SavedKg: '285 kg',
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  const ProfileSectionLabel(label: 'Account'),
                  ProfileSurfaceCard(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        ProfileAccountTile(
                          icon: Icons.trending_up_rounded,
                          iconBackground: const Color(0xFFE4F4E8),
                          title: 'My Impact',
                          subtitle: 'Charges, energy & CO₂',
                          badge: 'Top 5%',
                          onTap: () => context.push(RouteConstants.profileMyImpact),
                        ),
                        ProfileAccountTile(
                          icon: Icons.person_outline_rounded,
                          iconBackground: const Color(0xFFE3F2FD),
                          title: 'Personal Information',
                          subtitle: 'Name, email & phone',
                          onTap: () =>
                              context.push(RouteConstants.profilePersonalInfo),
                        ),
                        ProfileAccountTile(
                          icon: Icons.directions_car_outlined,
                          iconBackground: const Color(0xFFE4F4E8),
                          title: 'My Vehicles',
                          subtitle: 'Tesla Model 3 +1',
                          badge: '2 cars',
                          onTap: () =>
                              context.push(RouteConstants.profileMyVehicles),
                        ),
                        ProfileAccountTile(
                          icon: Icons.settings_outlined,
                          iconBackground: const Color(0xFFFFF3E0),
                          title: 'Settings',
                          subtitle: 'Notifications, privacy & app',
                          showDivider: false,
                          onTap: () =>
                              context.push(RouteConstants.profileSettings),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  ProfileSectionLabel(
                    label: 'Achievements',
                    trailing: GestureDetector(
                      onTap: () => context.push(RouteConstants.profileMyImpact),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'View all',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: AppColors.homeIconGreen,
                            ),
                          ),
                          Icon(
                            Icons.chevron_right_rounded,
                            size: 18,
                            color: AppColors.homeIconGreen,
                          ),
                        ],
                      ),
                    ),
                  ),
                  ProfileSurfaceCard(
                    child: Row(
                      children: [
                        for (var i = 0; i < ProfileAchievements.preview.length; i++) ...[
                          if (i > 0) const SizedBox(width: 12),
                          Expanded(
                            child: ProfileAchievementBadge(
                              achievement: ProfileAchievements.preview[i],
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
