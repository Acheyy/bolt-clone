import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/theme/bolt_colors.dart';
import '../../shared/providers/ride_provider.dart';
import '../../shared/widgets/map_placeholder.dart';
import 'widgets/driver_info_card.dart';

class DriverEnRouteScreen extends StatefulWidget {
  const DriverEnRouteScreen({super.key});

  @override
  State<DriverEnRouteScreen> createState() => _DriverEnRouteScreenState();
}

class _DriverEnRouteScreenState extends State<DriverEnRouteScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _driverAnimController;
  bool _driverArrived = false;
  Timer? _arrivalTimer;

  @override
  void initState() {
    super.initState();
    _driverAnimController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..forward();

    _arrivalTimer = Timer(const Duration(seconds: 4), () {
      if (mounted) {
        setState(() => _driverArrived = true);
      }
    });
  }

  @override
  void dispose() {
    _driverAnimController.dispose();
    _arrivalTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RideProvider>();
    final driver = provider.assignedDriver;
    if (driver == null) return const SizedBox.shrink();

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _driverAnimController,
              builder: (context, child) {
                return MapPlaceholder(
                  showPickupPin: true,
                  showDriverMarker: true,
                  driverProgress: _driverAnimController.value,
                );
              },
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: _driverArrived
                      ? BoltColors.primary
                      : BoltColors.surface,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(
                      _driverArrived
                          ? Icons.check_circle_rounded
                          : Icons.directions_car_rounded,
                      color: _driverArrived
                          ? Colors.white
                          : BoltColors.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _driverArrived
                            ? 'Your driver has arrived!'
                            : 'Driver is on the way · ${(4 - (4 * _driverAnimController.value).round()).clamp(1, 4)} min',
                        style: Theme.of(context)
                            .textTheme
                            .titleSmall
                            ?.copyWith(
                              color: _driverArrived
                                  ? Colors.white
                                  : BoltColors.textPrimary,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                color: BoltColors.surface,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(20)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 20,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: BoltColors.divider,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    DriverInfoCard(
                      driver: driver,
                      onCall: () {},
                      onMessage: () {},
                    ),
                    const Divider(height: 1),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                provider.cancelRide();
                                context.go('/home');
                              },
                              style: OutlinedButton.styleFrom(
                                foregroundColor: BoltColors.error,
                                side: const BorderSide(
                                    color: BoltColors.error),
                              ),
                              child: const Text('Cancel ride'),
                            ),
                          ),
                          if (_driverArrived) ...[
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  provider.startRide();
                                  context
                                      .pushReplacement('/ride-in-progress');
                                },
                                child: const Text('Start ride'),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
