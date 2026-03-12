import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/theme/bolt_colors.dart';
import '../../shared/providers/ride_provider.dart';
import '../../shared/widgets/bolt_button.dart';
import '../../shared/widgets/rating_stars.dart';

class RideCompletedScreen extends StatelessWidget {
  const RideCompletedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RideProvider>();
    final driver = provider.assignedDriver;
    final category = provider.selectedCategory;

    return Scaffold(
      backgroundColor: BoltColors.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 24),
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: BoltColors.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle_rounded,
                  color: BoltColors.primary,
                  size: 40,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "You've arrived!",
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'Thanks for riding with Bolt',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: BoltColors.textSecondary,
                    ),
              ),
              const SizedBox(height: 32),

              // Fare breakdown
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: BoltColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    _FareRow(
                      label: 'Route',
                      value:
                          '${provider.pickup?.name ?? "Pickup"} → ${provider.destination?.name ?? "Destination"}',
                      isBold: false,
                    ),
                    const SizedBox(height: 12),
                    _FareRow(
                      label: 'Category',
                      value: category?.name ?? 'Bolt',
                    ),
                    const SizedBox(height: 12),
                    _FareRow(label: 'Base fare', value: '€2.50'),
                    const SizedBox(height: 8),
                    _FareRow(label: 'Distance (5.2 km)', value: '€2.60'),
                    const SizedBox(height: 8),
                    _FareRow(label: 'Time (12 min)', value: '€1.20'),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: Divider(),
                    ),
                    _FareRow(
                      label: 'Total',
                      value:
                          '€${category?.price.toStringAsFixed(2) ?? "6.30"}',
                      isBold: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Rate your driver
              if (driver != null) ...[
                Text(
                  'Rate your driver',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                CircleAvatar(
                  radius: 30,
                  backgroundColor: BoltColors.primary.withValues(alpha: 0.15),
                  child: Text(
                    driver.name.split(' ').map((w) => w[0]).join(),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: BoltColors.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  driver.name,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 16),
                InteractiveRatingStars(
                  rating: provider.driverRating,
                  onRatingChanged: provider.setDriverRating,
                ),
              ],
              const SizedBox(height: 28),

              // Tips
              Text(
                'Add a tip',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              Text(
                '100% of the tip goes to your driver',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _TipButton(
                    label: 'No tip',
                    isSelected: provider.tipAmount == 0,
                    onTap: () => provider.setTip(0),
                  ),
                  const SizedBox(width: 10),
                  _TipButton(
                    label: '€1',
                    isSelected: provider.tipAmount == 1,
                    onTap: () => provider.setTip(1),
                  ),
                  const SizedBox(width: 10),
                  _TipButton(
                    label: '€2',
                    isSelected: provider.tipAmount == 2,
                    onTap: () => provider.setTip(2),
                  ),
                  const SizedBox(width: 10),
                  _TipButton(
                    label: '€5',
                    isSelected: provider.tipAmount == 5,
                    onTap: () => provider.setTip(5),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              BoltButton(
                label: 'Done',
                onPressed: () {
                  provider.reset();
                  context.go('/home');
                },
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'Report an issue',
                  style: TextStyle(
                    color: BoltColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _FareRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;

  const _FareRow({
    required this.label,
    required this.value,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: isBold
                ? Theme.of(context).textTheme.titleMedium
                : Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: BoltColors.textSecondary,
                    ),
          ),
        ),
        Text(
          value,
          style: isBold
              ? Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  )
              : Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}

class _TipButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _TipButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? BoltColors.primary.withValues(alpha: 0.1)
              : BoltColors.surfaceVariant,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? BoltColors.primary : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: isSelected ? BoltColors.primary : BoltColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
