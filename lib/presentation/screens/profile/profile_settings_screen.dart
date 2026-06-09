import 'package:flutter/material.dart';
import 'package:zvolta_flutter/core/constants/app_colors.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_screen_scaffold.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_section_label.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_sub_screen_header.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_surface_card.dart';

class ProfileSettingsScreen extends StatefulWidget {
  const ProfileSettingsScreen({super.key});

  @override
  State<ProfileSettingsScreen> createState() => _ProfileSettingsScreenState();
}

class _ProfileSettingsScreenState extends State<ProfileSettingsScreen> {
  bool _pushNotifications = true;

  @override
  Widget build(BuildContext context) {
    return ProfileScreenScaffold(
      respectBottomInset: true,
      body: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(
              child: ProfileSubScreenHeader(
                title: 'Settings',
                subtitle: 'Preferences & app',
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  const ProfileSectionLabel(label: 'Preferences'),
                  ProfileSurfaceCard(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        // _SettingsTile(
                        //   icon: Icons.notifications_outlined,
                        //   iconBg: const Color(0xFFE3F2FD),
                        //   iconColor: AppColors.mapPinBlueColor,
                        //   title: 'Push Notifications',
                        //   subtitle: 'Charging & booking alerts',
                        //   trailing: Switch.adaptive(
                        //     value: _pushNotifications,
                        //     activeTrackColor: AppColors.homeIconGreen,
                        //     onChanged: (value) {
                        //       setState(() => _pushNotifications = value);
                        //     },
                        //   ),
                        // ),
                        // const Divider(height: 1, color: AppColors.myAccountBorderColor),
                        // const _SettingsTile(
                        //   icon: Icons.credit_card_outlined,
                        //   iconBg: Color(0xFFE4F4E8),
                        //   iconColor: AppColors.homePrimaryGreen,
                        //   title: 'Payment Methods',
                        //   subtitle: '1 card linked',
                        //   showChevron: true,
                        // ),
                        const Divider(height: 1, color: AppColors.myAccountBorderColor),
                        const _SettingsTile(
                          icon: Icons.shield_outlined,
                          iconBg: Color(0xFFFFF3E0),
                          iconColor: AppColors.homeRangeImpactOrange,
                          title: 'Terms & Conditions',
                          subtitle: 'Data & permissions',
                          showChevron: true,
                        ),
                        const Divider(height: 1, color: AppColors.myAccountBorderColor),
                        const _SettingsTile(
                          icon: Icons.help_outline_rounded,
                          iconBg: Color(0xFFFFF3CD),
                          iconColor: Color(0xFFE6A800),
                          title: 'Help & Support',
                          subtitle: 'FAQs and contact',
                          showChevron: true,
                          showDivider: false,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const ProfileSectionLabel(label: 'More'),
                  ProfileSurfaceCard(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: const _SettingsTile(
                      icon: Icons.brush_outlined,
                      iconBg: AppColors.homePrimaryGreen,
                      iconColor: AppColors.whiteColor,
                      title: 'Language & App Settings',
                      subtitle: 'More personalization is on the way.',
                      subtitleColor: AppColors.homeIconGreen,
                      badge: 'COMING SOON',
                      showDivider: false,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ProfileSurfaceCard(
                    child: Column(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: AppColors.homePrimaryGreen,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.bolt_rounded,
                            color: AppColors.whiteColor,
                            size: 28,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'ZVolta EV App',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: AppColors.blackColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Version 1.0.0 · Charging Network',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.homeSubtitleGrey,
                          ),
                        ),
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

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    this.subtitleColor,
    this.trailing,
    this.badge,
    this.showChevron = false,
    this.showDivider = true,
  });

  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;
  final Color? subtitleColor;
  final Widget? trailing;
  final String? badge;
  final bool showChevron;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, size: 22, color: iconColor),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.blackColor,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: subtitleColor ?? AppColors.homeSubtitleGrey,
                      ),
                    ),
                  ],
                ),
              ),
              if (badge != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF3CD),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    badge!,
                    style: const TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF8B6914),
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
              if (trailing != null) trailing!,
              if (showChevron)
                const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.homeSubtitleGrey,
                  size: 22,
                ),
            ],
          ),
        ),
        if (showDivider)
          const Divider(height: 1, color: AppColors.myAccountBorderColor),
      ],
    );
  }
}
