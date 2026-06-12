import 'package:flutter/material.dart';
import 'package:zvolta_flutter/core/constants/app_colors.dart';
import 'package:zvolta_flutter/domain/entities/booking_entity.dart';

/// Compact history row: station, time/energy summary, cost and status.
class HistoryBookingTile extends StatelessWidget {
  const HistoryBookingTile({
    super.key,
    required this.booking,
    required this.onTap,
  });

  final BookingEntity booking;
  final VoidCallback onTap;

  String get _subtitle {
    final parts = <String>[
      if (booking.timeAgo != null) booking.timeAgo!,
      if (booking.energyKwh != null)
        '${booking.energyKwh!.toStringAsFixed(2)} kWh',
    ];
    return parts.join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: AppColors.bottomNavActivePillColor,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.bolt_rounded,
                color: AppColors.homeIconGreen,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    booking.stationName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.blackColor,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    _subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: AppColors.homeSubtitleGrey,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'PKR ${booking.totalCostPkr?.toStringAsFixed(2) ?? '0.00'}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: AppColors.blackColor,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  booking.statusLabel,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.homeIconGreen,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 4),
            const Icon(
              Icons.chevron_right_rounded,
              size: 20,
              color: AppColors.homeSubtitleGrey,
            ),
          ],
        ),
      ),
    );
  }
}

/// White rounded surface that stacks [HistoryBookingTile]s with dividers,
/// matching the grouped history list design.
class HistoryBookingsCard extends StatelessWidget {
  const HistoryBookingsCard({
    super.key,
    required this.bookings,
    required this.onBookingTap,
  });

  final List<BookingEntity> bookings;
  final void Function(BookingEntity booking) onBookingTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.whiteColor,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.homeCardBorder.withValues(alpha: 0.6),
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            for (var i = 0; i < bookings.length; i++) ...[
              HistoryBookingTile(
                booking: bookings[i],
                onTap: () => onBookingTap(bookings[i]),
              ),
              if (i < bookings.length - 1)
                Divider(
                  height: 1,
                  indent: 14,
                  endIndent: 14,
                  color: AppColors.homeCardBorder.withValues(alpha: 0.45),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
