import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zvolta_flutter/core/constants/route_constants.dart';
import 'package:zvolta_flutter/presentation/screens/auth/login_screen.dart';
import 'package:zvolta_flutter/presentation/screens/auth/signup_screen.dart';
import 'package:zvolta_flutter/presentation/screens/charge_sessions/charge_sessions_screen.dart';
import 'package:zvolta_flutter/presentation/screens/bookings/bookings_screen.dart';
import 'package:zvolta_flutter/presentation/screens/bookings/my_bookings_history_screen.dart';
import 'package:zvolta_flutter/presentation/screens/home/home_screen.dart';
import 'package:zvolta_flutter/presentation/screens/main/main_shell_screen.dart';
import 'package:zvolta_flutter/presentation/screens/map/map_screen.dart';
import 'package:zvolta_flutter/presentation/screens/profile/my_impact_screen.dart';
import 'package:zvolta_flutter/presentation/screens/profile/my_vehicles_screen.dart';
import 'package:zvolta_flutter/presentation/screens/profile/personal_information_screen.dart';
import 'package:zvolta_flutter/presentation/screens/profile/profile_screen.dart';
import 'package:zvolta_flutter/presentation/screens/profile/profile_settings_screen.dart';
import 'package:zvolta_flutter/presentation/screens/splash/splash_screen.dart';
import 'package:zvolta_flutter/presentation/screens/wallet/wallet_screen.dart';

/// Global navigator key for GoRouter.
final rootNavigatorKey = GlobalKey<NavigatorState>();

/// Application router configuration.
class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: RouteConstants.splash,
    routes: [
      GoRoute(
        path: RouteConstants.splash,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RouteConstants.login,
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RouteConstants.signup,
        name: 'signup',
        builder: (context, state) => const SignUpScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainShellScreen(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteConstants.home,
                name: 'home',
                builder: (context, state) => const HomeScreen(),
                routes: [
                  GoRoute(
                    path: 'charge-sessions',
                    name: 'chargeSessions',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (context, state) =>
                        const ChargeSessionsScreen(),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteConstants.map,
                name: 'map',
                builder: (context, state) => const MapScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteConstants.bookings,
                name: 'bookings',
                builder: (context, state) => const BookingsScreen(),
                routes: [
                  GoRoute(
                    path: 'history',
                    name: 'bookingsHistory',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (context, state) =>
                        const MyBookingsHistoryScreen(),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteConstants.wallet,
                name: 'wallet',
                builder: (context, state) => const WalletScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteConstants.profile,
                name: 'profile',
                builder: (context, state) => const ProfileScreen(),
                routes: [
                  GoRoute(
                    path: 'my-impact',
                    name: 'profileMyImpact',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (context, state) => const MyImpactScreen(),
                  ),
                  GoRoute(
                    path: 'personal-information',
                    name: 'profilePersonalInfo',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (context, state) =>
                        const PersonalInformationScreen(),
                  ),
                  GoRoute(
                    path: 'my-vehicles',
                    name: 'profileMyVehicles',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (context, state) => const MyVehiclesScreen(),
                  ),
                  GoRoute(
                    path: 'settings',
                    name: 'profileSettings',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (context, state) => const ProfileSettingsScreen(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
