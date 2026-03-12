import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/theme/bolt_colors.dart';
import '../../shared/providers/ride_provider.dart';
import '../../shared/widgets/map_placeholder.dart';
import 'widgets/driver_info_card.dart';

class RideInProgressScreen extends StatefulWidget {
  const RideInProgressScreen({super.key});

  @override
  State<RideInProgressScreen> createState() => _RideInProgressScreenState();
}

class _RideInProgressScreenState extends State<RideInProgressScreen> {
  int _etaMinutes = 12;
  Timer? _etaTimer;
  bool _showSafetyMenu = false;

  @override
  void initState() {
    super.initState();
    _etaTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (mounted && _etaMinutes > 0) {
        setState(() => _etaMinutes--);
      }
    });
  }

  @override
  void dispose() {
    _etaTimer?.cancel();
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
          const Positioned.fill(
            child: MapPlaceholder(
              showPickupPin: false,
              showRoute: true,
              showDriverMarker: true,
              driverProgress: 0.5,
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
                  color: BoltColors.primary,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: BoltColors.primary.withValues(alpha: 0.3),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.navigation_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Heading to ${provider.destination?.name ?? "destination"}',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(color: Colors.white),
                          ),
                          Text(
                            '$_etaMinutes min remaining',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                    color:
                                        Colors.white.withValues(alpha: 0.8)),
                          ),
                        ],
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
                    DriverInfoCard(driver: driver, compact: true),
                    const Divider(height: 1),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 12),
                      child: Row(
                        children: [
                          _QuickAction(
                            icon: Icons.shield_rounded,
                            label: 'Safety',
                            onTap: () =>
                                setState(() => _showSafetyMenu = true),
                          ),
                          const SizedBox(width: 16),
                          _QuickAction(
                            icon: Icons.share_rounded,
                            label: 'Share trip',
                            onTap: () {},
                          ),
                          const Spacer(),
                          ElevatedButton(
                            onPressed: () {
                              provider.completeRide();
                              context.pushReplacement('/ride-completed');
                            },
                            style: ElevatedButton.styleFrom(
                              minimumSize: const Size(120, 44),
                            ),
                            child: const Text('Complete'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (_showSafetyMenu) _buildSafetyOverlay(),
        ],
      ),
    );
  }

  Widget _buildSafetyOverlay() {
    return GestureDetector(
      onTap: () => setState(() => _showSafetyMenu = false),
      child: Container(
        color: Colors.black54,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            GestureDetector(
              onTap: () {},
              child: Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: BoltColors.surface,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.shield_rounded,
                            color: BoltColors.primary),
                        const SizedBox(width: 10),
                        Text(
                          'Safety toolkit',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const Spacer(),
                        IconButton(
                          icon: const Icon(Icons.close_rounded),
                          onPressed: () =>
                              setState(() => _showSafetyMenu = false),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _SafetyOption(
                      icon: Icons.share_location_rounded,
                      title: 'Share trip',
                      subtitle: 'Share your ride details with someone',
                      onTap: () {},
                    ),
                    _SafetyOption(
                      icon: Icons.emergency_rounded,
                      title: 'Emergency assist',
                      subtitle: 'Alert emergency services',
                      onTap: () {},
                      isEmergency: true,
                    ),
                    _SafetyOption(
                      icon: Icons.mic_rounded,
                      title: 'Record audio',
                      subtitle: 'Record trip audio for safety',
                      onTap: () {},
                    ),
                    _SafetyOption(
                      icon: Icons.phone_locked_rounded,
                      title: 'Private number',
                      subtitle: 'Your number is hidden from the driver',
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: BoltColors.surfaceVariant,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: BoltColors.textPrimary, size: 20),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ],
      ),
    );
  }
}

class _SafetyOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool isEmergency;

  const _SafetyOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.isEmergency = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: isEmergency
              ? BoltColors.error.withValues(alpha: 0.1)
              : BoltColors.surfaceVariant,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          color: isEmergency ? BoltColors.error : BoltColors.textSecondary,
          size: 20,
        ),
      ),
      title: Text(title, style: Theme.of(context).textTheme.titleSmall),
      subtitle: Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
    );
  }
}
