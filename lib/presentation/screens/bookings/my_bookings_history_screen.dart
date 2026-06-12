import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zvolta_flutter/core/constants/app_colors.dart';
import 'package:zvolta_flutter/core/di/injection.dart';
import 'package:zvolta_flutter/presentation/bloc/bookings/bookings_bloc.dart';
import 'package:zvolta_flutter/presentation/bloc/bookings/bookings_event.dart';
import 'package:zvolta_flutter/presentation/bloc/bookings/bookings_state.dart';
import 'package:zvolta_flutter/presentation/widgets/app_error_view.dart';
import 'package:zvolta_flutter/presentation/widgets/app_loading_indicator.dart';
import 'package:zvolta_flutter/presentation/widgets/bookings/charging_receipt_bottom_sheet.dart';
import 'package:zvolta_flutter/presentation/widgets/bookings/history_booking_tile.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_screen_scaffold.dart';
import 'package:zvolta_flutter/presentation/widgets/profile/profile_sub_screen_header.dart';

/// Full charging history, opened from "View all" on the bookings tab.
class MyBookingsHistoryScreen extends StatelessWidget {
  const MyBookingsHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<BookingsBloc>()..add(const BookingsRequested()),
      child: const _MyBookingsHistoryView(),
    );
  }
}

class _MyBookingsHistoryView extends StatelessWidget {
  const _MyBookingsHistoryView();

  @override
  Widget build(BuildContext context) {
    return ProfileScreenScaffold(
      respectBottomInset: true,
      body: BlocBuilder<BookingsBloc, BookingsState>(
        builder: (context, state) {
          final historyCount =
              state is BookingsLoaded ? state.historyBookings.length : 0;

          return Column(
            children: [
              ProfileSubScreenHeader(
                title: 'My bookings',
                subtitle:
                    '$historyCount completed session${historyCount == 1 ? '' : 's'}',
              ),
              Expanded(
                child: switch (state) {
                  BookingsInitial() || BookingsLoading() =>
                    const AppLoadingIndicator(message: 'Loading bookings...'),
                  BookingsFailure(:final message) => AppErrorView(
                      message: message,
                      onRetry: () => context
                          .read<BookingsBloc>()
                          .add(const BookingsRefreshRequested()),
                    ),
                  BookingsLoaded() => _HistoryList(state: state),
                },
              ),
            ],
          );
        },
      ),
    );
  }
}

class _HistoryList extends StatelessWidget {
  const _HistoryList({required this.state});

  final BookingsLoaded state;

  @override
  Widget build(BuildContext context) {
    final historyBookings = state.historyBookings;

    if (historyBookings.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Text(
            'Your completed sessions will appear here',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.homeSubtitleGrey,
            ),
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        context.read<BookingsBloc>().add(const BookingsRefreshRequested());
        await context.read<BookingsBloc>().stream.firstWhere(
              (s) => s is BookingsLoaded || s is BookingsFailure,
            );
      },
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          HistoryBookingsCard(
            bookings: historyBookings,
            onBookingTap: (booking) =>
                ChargingReceiptBottomSheet.show(context, booking),
          ),
        ],
      ),
    );
  }
}
