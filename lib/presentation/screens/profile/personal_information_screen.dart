import 'package:flutter/material.dart';
import 'package:zvolta_flutter/core/constants/app_colors.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_screen_scaffold.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_sub_screen_header.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_surface_card.dart';

class PersonalInformationScreen extends StatelessWidget {
  const PersonalInformationScreen({super.key});

  static const _fields = [
    (Icons.person_outline_rounded, 'Full Name', 'Driver 2'),
    (Icons.alternate_email_rounded, 'User Name', 'driver-2'),
    (Icons.mail_outline_rounded, 'Email', 'friver2@gmail.com'),
    (Icons.phone_outlined, 'Phone', '+92 312 8754213'),
  ];

  @override
  Widget build(BuildContext context) {
    return ProfileScreenScaffold(
      respectBottomInset: true,
      body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: ProfileSubScreenHeader(
                title: 'Personal Information',
                subtitle: 'Your account details',
                trailing: ProfileHeaderIconButton(
                  icon: Icons.edit_outlined,
                  onTap: () {},
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  ProfileSurfaceCard(
                    child: Column(
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              width: 88,
                              height: 88,
                              decoration: BoxDecoration(
                                color: AppColors.homePrimaryGreen,
                                borderRadius: BorderRadius.circular(22),
                              ),
                              child: const Icon(
                                Icons.person_rounded,
                                size: 44,
                                color: AppColors.whiteColor,
                              ),
                            ),
                            Positioned(
                              right: -4,
                              bottom: -4,
                              child: Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  color: AppColors.mapPinBlueColor,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.whiteColor,
                                    width: 2,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.camera_alt_rounded,
                                  size: 14,
                                  color: AppColors.whiteColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Driver 2',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: AppColors.blackColor,
                              ),
                            ),
                            SizedBox(width: 6),
                            Icon(
                              Icons.verified_rounded,
                              size: 18,
                              color: AppColors.mapPinBlueColor,
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Verified EV driver · Mar 2024',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.homeSubtitleGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  ProfileSurfaceCard(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        for (var i = 0; i < _fields.length; i++) ...[
                          _InfoRow(
                            icon: _fields[i].$1,
                            label: _fields[i].$2,
                            value: _fields[i].$3,
                          ),
                          if (i < _fields.length - 1)
                            const Divider(
                              height: 1,
                              color: AppColors.myAccountBorderColor,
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

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.bottomNavActivePillColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 20, color: AppColors.homePrimaryGreen),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.homeSubtitleGrey,
              ),
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.blackColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
