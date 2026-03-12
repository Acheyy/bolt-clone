import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/home/home_screen.dart';
import '../../features/search/destination_search_screen.dart';
import '../../features/booking/ride_selection_sheet.dart';
import '../../features/ride/finding_driver_screen.dart';
import '../../features/ride/driver_en_route_screen.dart';
import '../../features/ride/ride_in_progress_screen.dart';
import '../../features/ride/ride_completed_screen.dart';
import '../../features/history/ride_history_screen.dart';
import '../../features/history/ride_detail_screen.dart';
import '../../features/payment/payment_methods_screen.dart';
import '../../features/promotions/promotions_screen.dart';
import '../../features/settings/settings_screen.dart';

CustomTransitionPage<void> _fadeTransition(Widget child, GoRouterState state) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(opacity: animation, child: child);
    },
  );
}

CustomTransitionPage<void> _slideUpTransition(
    Widget child, GoRouterState state) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 350),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.15),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOut)),
        child: FadeTransition(opacity: animation, child: child),
      );
    },
  );
}

class AppRouter {
  AppRouter._();

  static final router = GoRouter(
    initialLocation: '/home',
    routes: [
      GoRoute(
        path: '/home',
        pageBuilder: (context, state) =>
            _fadeTransition(const HomeScreen(), state),
      ),
      GoRoute(
        path: '/search',
        pageBuilder: (context, state) =>
            _slideUpTransition(const DestinationSearchScreen(), state),
      ),
      GoRoute(
        path: '/ride-selection',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const RideSelectionScreen(),
          transitionDuration: const Duration(milliseconds: 400),
          transitionsBuilder:
              (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 1),
                end: Offset.zero,
              ).animate(CurvedAnimation(
                  parent: animation, curve: Curves.easeOutCubic)),
              child: child,
            );
          },
        ),
      ),
      GoRoute(
        path: '/finding-driver',
        pageBuilder: (context, state) =>
            _fadeTransition(const FindingDriverScreen(), state),
      ),
      GoRoute(
        path: '/driver-en-route',
        pageBuilder: (context, state) =>
            _fadeTransition(const DriverEnRouteScreen(), state),
      ),
      GoRoute(
        path: '/ride-in-progress',
        pageBuilder: (context, state) =>
            _fadeTransition(const RideInProgressScreen(), state),
      ),
      GoRoute(
        path: '/ride-completed',
        pageBuilder: (context, state) =>
            _slideUpTransition(const RideCompletedScreen(), state),
      ),
      GoRoute(
        path: '/ride-history',
        pageBuilder: (context, state) =>
            _slideUpTransition(const RideHistoryScreen(), state),
      ),
      GoRoute(
        path: '/ride-detail',
        pageBuilder: (context, state) {
          final rideIndex = state.extra as int? ?? 0;
          return _slideUpTransition(
              RideDetailScreen(rideIndex: rideIndex), state);
        },
      ),
      GoRoute(
        path: '/payment',
        pageBuilder: (context, state) =>
            _slideUpTransition(const PaymentMethodsScreen(), state),
      ),
      GoRoute(
        path: '/promotions',
        pageBuilder: (context, state) =>
            _slideUpTransition(const PromotionsScreen(), state),
      ),
      GoRoute(
        path: '/settings',
        pageBuilder: (context, state) =>
            _slideUpTransition(const SettingsScreen(), state),
      ),
    ],
  );
}
