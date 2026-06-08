import 'package:flutter/material.dart';
import 'package:zvolta_flutter/core/constants/app_colors.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_surface_card.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_vehicle.dart';

class ProfileVehicleCard extends StatelessWidget {
  const ProfileVehicleCard({
    super.key,
    required this.vehicle,
    required this.onEditTap,
    required this.onDeleteTap,
    this.chargePercent = 82,
  });

  final ProfileVehicle vehicle;
  final VoidCallback onEditTap;
  final VoidCallback onDeleteTap;
  final int chargePercent;

  @override
  Widget build(BuildContext context) {
    return ProfileSurfaceCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (vehicle.isPrimary) _VehicleHero(vehicle: vehicle, chargePercent: chargePercent),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!vehicle.isPrimary) ...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: _VehicleTitle(vehicle: vehicle)),
                      _VehicleActions(
                        onEditTap: onEditTap,
                        onDeleteTap: onDeleteTap,
                      ),
                    ],
                  ),
                ] else ...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: _VehicleTitle(vehicle: vehicle)),
                      _VehicleActions(
                        onEditTap: onEditTap,
                        onDeleteTap: onDeleteTap,
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: _VehicleStatBox(
                        icon: Icons.battery_charging_full_rounded,
                        iconColor: AppColors.homeIconGreen,
                        label: 'Capacity',
                        value: '${vehicle.capacityKwh} kWh',
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _VehicleStatBox(
                        icon: Icons.trending_up_rounded,
                        iconColor: AppColors.homeIconGreen,
                        label: 'Efficiency',
                        value: '${vehicle.efficiencyKmPerKwh.toInt()} KM/kWh',
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _VehicleStatBox(
                        icon: Icons.bolt_rounded,
                        iconColor: AppColors.homeRangeImpactOrange,
                        label: 'Charges',
                        value: vehicle.charges.toString(),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const Divider(height: 1, color: AppColors.myAccountBorderColor),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Total Energy Charged',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.homeSubtitleGrey,
                        ),
                      ),
                    ),
                    Text(
                      '${vehicle.totalEnergyChargedKwh} kWh',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: AppColors.blackColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _VehicleHero extends StatelessWidget {
  const _VehicleHero({
    required this.vehicle,
    required this.chargePercent,
  });

  final ProfileVehicle vehicle;
  final int chargePercent;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          child: Container(
            width: double.infinity,
            height: 150,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFE8F5EE),
                  Color(0xFFD4EDDF),
                ],
              ),
            ),
            child: Icon(
              Icons.directions_car_filled_outlined,
              size: 100,
              color: AppColors.homeIconGreen.withValues(alpha: 0.25),
            ),
          ),
        ),
        Positioned(
          top: 12,
          left: 12,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.homePrimaryGreen,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.check_circle_rounded,
                  size: 14,
                  color: AppColors.whiteColor,
                ),
                SizedBox(width: 4),
                Text(
                  'Primary',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.whiteColor,
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: 12,
          right: 12,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: AppColors.blackColor.withValues(alpha: 0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    value: chargePercent / 100,
                    strokeWidth: 3,
                    backgroundColor: AppColors.shimmerGreyColor,
                    color: AppColors.homePrimaryGreen,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '$chargePercent% charge',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.blackColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _VehicleTitle extends StatelessWidget {
  const _VehicleTitle({required this.vehicle});

  final ProfileVehicle vehicle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          vehicle.registrationNumber,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: AppColors.blackColor,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          '${vehicle.make} ${vehicle.model} · ${vehicle.year}',
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.homeSubtitleGrey,
          ),
        ),
      ],
    );
  }
}

class _VehicleActions extends StatelessWidget {
  const _VehicleActions({
    required this.onEditTap,
    required this.onDeleteTap,
  });

  final VoidCallback onEditTap;
  final VoidCallback onDeleteTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _ActionButton(
          icon: Icons.edit_outlined,
          borderColor: AppColors.myAccountBorderColor,
          iconColor: AppColors.greyColor,
          onTap: onEditTap,
        ),
        const SizedBox(width: 8),
        _ActionButton(
          icon: Icons.delete_outline_rounded,
          borderColor: AppColors.removeColor.withValues(alpha: 0.35),
          iconColor: AppColors.removeColor,
          onTap: onDeleteTap,
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.borderColor,
    required this.iconColor,
    required this.onTap,
  });

  final IconData icon;
  final Color borderColor;
  final Color iconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: borderColor),
        ),
        child: Icon(icon, size: 18, color: iconColor),
      ),
    );
  }
}

class _VehicleStatBox extends StatelessWidget {
  const _VehicleStatBox({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.homeBadgeBackground,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Icon(icon, size: 18, color: iconColor),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
              color: AppColors.homeSubtitleGrey,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: AppColors.blackColor,
            ),
          ),
        ],
      ),
    );
  }
}
