import 'package:flutter/material.dart';
import '../../../core/theme/bolt_colors.dart';
import '../../../data/models/driver.dart';
import '../../../shared/widgets/rating_stars.dart';

class DriverInfoCard extends StatelessWidget {
  final Driver driver;
  final bool compact;
  final VoidCallback? onCall;
  final VoidCallback? onMessage;

  const DriverInfoCard({
    super.key,
    required this.driver,
    this.compact = false,
    this.onCall,
    this.onMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: compact ? 22 : 28,
                backgroundColor: BoltColors.primary.withValues(alpha: 0.15),
                child: Text(
                  driver.name.split(' ').map((w) => w[0]).join(),
                  style: TextStyle(
                    fontSize: compact ? 14 : 18,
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
                      driver.name,
                      style: compact
                          ? Theme.of(context).textTheme.titleSmall
                          : Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        RatingStars(rating: driver.rating, size: 14),
                        const SizedBox(width: 8),
                        Text(
                          '· ${driver.totalRides} rides',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (onCall != null || onMessage != null) ...[
                if (onMessage != null)
                  _ActionButton(
                    icon: Icons.chat_bubble_outline_rounded,
                    onTap: onMessage!,
                  ),
                if (onCall != null) ...[
                  const SizedBox(width: 10),
                  _ActionButton(
                    icon: Icons.phone_rounded,
                    onTap: onCall!,
                  ),
                ],
              ],
            ],
          ),
          if (!compact) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: BoltColors.surfaceVariant,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: BoltColors.dark,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      driver.licensePlate,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          driver.carModel,
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall,
                        ),
                        Text(
                          driver.carColor,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ActionButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: BoltColors.surfaceVariant,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: BoltColors.textPrimary, size: 20),
      ),
    );
  }
}
