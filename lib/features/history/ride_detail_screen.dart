import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../core/theme/bolt_colors.dart';
import '../../data/mock/mock_rides.dart';
import '../../shared/widgets/rating_stars.dart';

class RideDetailScreen extends StatelessWidget {
  final int rideIndex;

  const RideDetailScreen({super.key, required this.rideIndex});

  @override
  Widget build(BuildContext context) {
    final rides = MockRides.history;
    if (rideIndex >= rides.length) return const SizedBox.shrink();
    final ride = rides[rideIndex];
    final dateFormat = DateFormat('EEEE, MMM d · HH:mm');

    return Scaffold(
      backgroundColor: BoltColors.background,
      appBar: AppBar(
        title: const Text('Ride details'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              dateFormat.format(ride.dateTime),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: BoltColors.textSecondary,
                  ),
            ),
            const SizedBox(height: 20),

            // Route
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: BoltColors.surface,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Column(
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: BoltColors.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                        Container(
                          width: 2,
                          height: 30,
                          color: BoltColors.divider,
                        ),
                        Container(
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            color: BoltColors.dark,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          ride.pickupAddress,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        const SizedBox(height: 22),
                        Text(
                          ride.destinationAddress,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Driver info
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: BoltColors.surface,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor:
                        BoltColors.primary.withValues(alpha: 0.15),
                    child: Text(
                      ride.driver.name.split(' ').map((w) => w[0]).join(),
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: BoltColors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          ride.driver.name,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            RatingStars(
                                rating: ride.driver.rating, size: 14),
                            const SizedBox(width: 6),
                            Text(
                              ride.driver.carModel,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 5),
                    decoration: BoxDecoration(
                      color: BoltColors.dark,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      ride.driver.licensePlate,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Receipt
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: BoltColors.surface,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Receipt',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 16),
                  _DetailRow(label: 'Category', value: ride.categoryName),
                  const SizedBox(height: 8),
                  _DetailRow(
                    label: 'Distance',
                    value: '${ride.distanceKm?.toStringAsFixed(1) ?? "-"} km',
                  ),
                  const SizedBox(height: 8),
                  _DetailRow(
                    label: 'Duration',
                    value: '${ride.durationMinutes ?? "-"} min',
                  ),
                  const SizedBox(height: 8),
                  _DetailRow(label: 'Base fare', value: '€2.50'),
                  const SizedBox(height: 8),
                  _DetailRow(
                    label: 'Distance charge',
                    value:
                        '€${((ride.fare - 2.50) * 0.6).toStringAsFixed(2)}',
                  ),
                  const SizedBox(height: 8),
                  _DetailRow(
                    label: 'Time charge',
                    value:
                        '€${((ride.fare - 2.50) * 0.4).toStringAsFixed(2)}',
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Divider(),
                  ),
                  _DetailRow(
                    label: 'Total',
                    value: '€${ride.fare.toStringAsFixed(2)}',
                    isBold: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.receipt_long_rounded, size: 18),
                label: const Text('Download receipt'),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () {},
                child: const Text(
                  'Report an issue',
                  style: TextStyle(color: BoltColors.textSecondary),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;

  const _DetailRow({
    required this.label,
    required this.value,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isBold
              ? Theme.of(context).textTheme.titleSmall
              : Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: BoltColors.textSecondary,
                  ),
        ),
        Text(
          value,
          style: isBold
              ? Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  )
              : Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}
