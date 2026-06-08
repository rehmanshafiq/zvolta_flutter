import 'package:flutter/material.dart';
import 'package:zvolta_flutter/core/constants/app_colors.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/add_vehicle_dialog.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_screen_scaffold.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_section_label.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_sparkline.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_sub_screen_header.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_surface_card.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_vehicle.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_vehicle_card.dart';

class MyVehiclesScreen extends StatefulWidget {
  const MyVehiclesScreen({super.key});

  @override
  State<MyVehiclesScreen> createState() => _MyVehiclesScreenState();
}

class _MyVehiclesScreenState extends State<MyVehiclesScreen> {
  static const _patterns = [
    ('Most Active Day', 'Wednesday'),
    ('Preferred Time', '12:00 PM'),
    ('Avg. Charge Duration', '18h 34m'),
    ('Favorite Station', 'Workhall PECHS'),
  ];

  final List<ProfileVehicle> _vehicles = [
    const ProfileVehicle(
      id: 'vehicle-1',
      make: 'Tesla',
      model: 'Model 3',
      year: '2022',
      registrationNumber: 'ISB-73473',
      isPrimary: true,
      capacityKwh: 8.9,
      efficiencyKmPerKwh: 5,
      charges: 498,
      totalEnergyChargedKwh: 526.3,
    ),
  ];

  int _nextVehicleId = 2;

  Future<void> _openAddVehicleDialog() async {
    final formData = await AddVehicleDialog.show(context);
    if (formData == null || !mounted) return;

    setState(() {
      _vehicles.add(
        formData.toVehicle(
          id: 'vehicle-${_nextVehicleId++}',
          isPrimary: _vehicles.isEmpty,
        ),
      );
    });
  }

  Future<void> _openEditVehicleDialog(ProfileVehicle vehicle) async {
    final formData = await AddVehicleDialog.show(
      context,
      initialData: ProfileVehicleFormData.fromVehicle(vehicle),
      title: 'Edit Vehicle',
      submitLabel: 'Save Changes',
    );
    if (formData == null || !mounted) return;

    setState(() {
      final index = _vehicles.indexWhere((item) => item.id == vehicle.id);
      if (index == -1) return;

      _vehicles[index] = formData.toVehicle(
        id: vehicle.id,
        isPrimary: vehicle.isPrimary,
        capacityKwh: vehicle.capacityKwh,
        efficiencyKmPerKwh: vehicle.efficiencyKmPerKwh,
        charges: vehicle.charges,
        totalEnergyChargedKwh: vehicle.totalEnergyChargedKwh,
      );
    });
  }

  Future<void> _confirmDeleteVehicle(ProfileVehicle vehicle) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Vehicle'),
        content: Text(
          'Remove ${vehicle.registrationNumber} from your vehicles?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.removeColor,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (shouldDelete != true || !mounted) return;

    setState(() {
      _vehicles.removeWhere((item) => item.id == vehicle.id);
      if (_vehicles.isNotEmpty && !_vehicles.any((item) => item.isPrimary)) {
        _vehicles[0] = _vehicles.first.copyWith(isPrimary: true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final vehicleCount = _vehicles.length;

    return ProfileScreenScaffold(
      respectBottomInset: true,
      body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: ProfileSubScreenHeader(
                title: 'My Vehicles',
                subtitle: '$vehicleCount vehicle${vehicleCount == 1 ? '' : 's'} linked',
                trailing: ProfileHeaderIconButton(
                  icon: Icons.add_rounded,
                  onTap: _openAddVehicleDialog,
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  if (_vehicles.isEmpty)
                    ProfileSurfaceCard(
                      child: const Text(
                        'No vehicles found',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.homeSubtitleGrey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    )
                  else
                    ..._vehicles.map(
                      (vehicle) => Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: ProfileVehicleCard(
                          vehicle: vehicle,
                          onEditTap: () => _openEditVehicleDialog(vehicle),
                          onDeleteTap: () => _confirmDeleteVehicle(vehicle),
                        ),
                      ),
                    ),
                  const ProfileSectionLabel(
                    label: 'Charging Patterns',
                    icon: Icons.calendar_today_outlined,
                    trailing: Icon(
                      Icons.info_outline_rounded,
                      size: 16,
                      color: AppColors.homeSubtitleGrey,
                    ),
                  ),
                  ProfileSurfaceCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const ProfileWeekBarChart(
                          values: [0.45, 0.55, 1.0, 0.6, 0.5, 0.4, 0.35],
                          labels: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
                          highlightIndex: 2,
                        ),
                        const SizedBox(height: 16),
                        for (var i = 0; i < _patterns.length; i++) ...[
                          _PatternRow(
                            label: _patterns[i].$1,
                            value: _patterns[i].$2,
                            highlight: i == _patterns.length - 1,
                          ),
                          if (i < _patterns.length - 1)
                            const Divider(
                              height: 1,
                              color: AppColors.myAccountBorderColor,
                            ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  _AddVehicleButton(onTap: _openAddVehicleDialog),
                ]),
              ),
            ),
          ],
        ),
    );
  }
}

class _PatternRow extends StatelessWidget {
  const _PatternRow({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  final String label;
  final String value;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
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
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: highlight
                    ? AppColors.homePrimaryGreen
                    : AppColors.blackColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AddVehicleButton extends StatelessWidget {
  const _AddVehicleButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.homePrimaryGreen,
            width: 1.5,
            strokeAlign: BorderSide.strokeAlignInside,
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.add_rounded,
              color: AppColors.homePrimaryGreen,
              size: 22,
            ),
            SizedBox(width: 8),
            Text(
              'Add New Vehicle',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.homePrimaryGreen,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
