import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zvolta_flutter/core/constants/app_colors.dart';
import 'package:zvolta_flutter/core/di/injection.dart';
import 'package:zvolta_flutter/domain/entities/booking_entity.dart';
import 'package:zvolta_flutter/presentation/bloc/bookings/bookings_bloc.dart';
import 'package:zvolta_flutter/presentation/bloc/bookings/bookings_event.dart';
import 'package:zvolta_flutter/presentation/bloc/bookings/bookings_state.dart';
import 'package:zvolta_flutter/presentation/widgets/app_error_view.dart';
import 'package:zvolta_flutter/presentation/widgets/app_loading_indicator.dart';
import 'package:zvolta_flutter/presentation/widgets/bookings/active_session_card.dart';
import 'package:zvolta_flutter/presentation/widgets/bookings/bookings_section_label.dart';
import 'package:zvolta_flutter/presentation/widgets/bookings/charging_receipt_bottom_sheet.dart';
import 'package:zvolta_flutter/presentation/widgets/bookings/history_booking_tile.dart';
import 'package:zvolta_flutter/presentation/widgets/bookings/upcoming_booking_card.dart';

/// Bookings tab — active session, upcoming reservations, and recent history.
class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<BookingsBloc>()..add(const BookingsRequested()),
      child: const _BookingsView(),
    );
  }
}

class _BookingsView extends StatelessWidget {
  const _BookingsView();

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.homeBackground,
      body: SafeArea(
        child: BlocBuilder<BookingsBloc, BookingsState>(
          builder: (context, state) {
            return switch (state) {
              BookingsInitial() || BookingsLoading() =>
                const AppLoadingIndicator(message: 'Loading bookings...'),
              BookingsFailure(:final message) => AppErrorView(
                  message: message,
                  onRetry: () => context
                      .read<BookingsBloc>()
                      .add(const BookingsRefreshRequested()),
                ),
              BookingsLoaded() => RefreshIndicator(
                  onRefresh: () async {
                    context
                        .read<BookingsBloc>()
                        .add(const BookingsRefreshRequested());
                    await context.read<BookingsBloc>().stream.firstWhere(
                          (s) => s is BookingsLoaded || s is BookingsFailure,
                        );
                  },
                  child: _BookingsContent(
                    state: state,
                    onScanTap: () => _showSnackBar(context, 'Opening scanner...'),
                  ),
                ),
            };
          },
        ),
      ),
    );
  }
}

class _BookingsContent extends StatelessWidget {
  const _BookingsContent({
    required this.state,
    required this.onScanTap,
  });

  /// Max history rows shown on the main screen; the rest live in "View all".
  static const _recentHistoryCount = 3;

  final BookingsLoaded state;
  final VoidCallback onScanTap;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<BookingsBloc>();
    final activeBookings = state.activeBookings;
    final upcomingBookings = state.upcomingBookings;
    final historyBookings = state.historyBookings;
    final recentHistory =
        historyBookings.take(_recentHistoryCount).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        _BookingsHeader(
          reservedCount: upcomingBookings.length,
          completedCount: historyBookings.length,
          onScanTap: onScanTap,
        ),
        const SizedBox(height: 22),
        const BookingsSectionLabel(
          icon: Icons.bolt_rounded,
          label: 'Active now',
        ),
        const SizedBox(height: 10),
        ActiveSessionCard(
          booking: activeBookings.isEmpty ? null : activeBookings.first,
          onScanTap: onScanTap,
        ),
        const SizedBox(height: 22),
        BookingsSectionLabel(
          icon: Icons.event_available_outlined,
          label: 'Upcoming',
          trailing: upcomingBookings.isEmpty
              ? null
              : BookingsCountBadge(count: upcomingBookings.length),
        ),
        const SizedBox(height: 10),
        if (upcomingBookings.isEmpty)
          const _SectionEmptyText(text: 'No upcoming reservations')
        else
          ...upcomingBookings.map(
            (booking) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: UpcomingBookingCard(
                booking: booking,
                onScanTap: onScanTap,
                onModifyTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Modify ${booking.stationName}')),
                  );
                },
                onCancelTap: () {
                  bloc.add(BookingCancelled(booking.id));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Booking cancelled')),
                  );
                },
              ),
            ),
          ),
        const SizedBox(height: 10),
        BookingsSectionLabel(
          icon: Icons.history_rounded,
          label: 'History',
          trailing: historyBookings.isEmpty
              ? null
              : BookingsViewAllLink(
                  onTap: () => context.pushNamed('bookingsHistory'),
                ),
        ),
        const SizedBox(height: 10),
        if (recentHistory.isEmpty)
          const _SectionEmptyText(text: 'Your completed sessions will appear here')
        else
          HistoryBookingsCard(
            bookings: recentHistory,
            onBookingTap: (booking) =>
                ChargingReceiptBottomSheet.show(context, booking),
          ),
      ],
    );
  }
}

class _BookingsHeader extends StatelessWidget {
  const _BookingsHeader({
    required this.reservedCount,
    required this.completedCount,
    required this.onScanTap,
  });

  final int reservedCount;
  final int completedCount;
  final VoidCallback onScanTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'My bookings',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: AppColors.homePrimaryGreen,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '$reservedCount reserved · $completedCount completed this month',
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.greyColor,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        GestureDetector(
          onTap: onScanTap,
          behavior: HitTestBehavior.opaque,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.homePrimaryGreen,
              borderRadius: BorderRadius.circular(26),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.qr_code_scanner_rounded,
                  color: AppColors.whiteColor,
                  size: 18,
                ),
                SizedBox(width: 8),
                Text(
                  'Scan',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.whiteColor,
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

class _SectionEmptyText extends StatelessWidget {
  const _SectionEmptyText({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.homeCardBorder.withValues(alpha: 0.6),
        ),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 13.5,
          color: AppColors.homeSubtitleGrey,
        ),
      ),
    );
  }
}
