import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/theme/bolt_colors.dart';
import '../../data/mock/mock_ride_categories.dart';
import '../../shared/providers/ride_provider.dart';
import '../../shared/widgets/bolt_button.dart';
import '../../shared/widgets/map_placeholder.dart';
import 'widgets/ride_type_card.dart';
import 'widgets/payment_selector.dart';

class RideSelectionScreen extends StatelessWidget {
  const RideSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RideProvider>();

    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(
            child: MapPlaceholder(
              showPickupPin: true,
              showRoute: true,
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => context.pop(),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: BoltColors.surface,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: const Icon(Icons.arrow_back_rounded,
                            size: 22),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          DraggableScrollableSheet(
            initialChildSize: 0.55,
            minChildSize: 0.35,
            maxChildSize: 0.75,
            builder: (context, scrollController) {
              return Container(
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
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 10, bottom: 4),
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: BoltColors.divider,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                      child: _RouteSummary(
                        pickup: provider.pickup?.name ?? 'Current location',
                        destination:
                            provider.destination?.name ?? 'Destination',
                      ),
                    ),
                    const Divider(height: 1),
                    Expanded(
                      child: ListView(
                        controller: scrollController,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        children: MockRideCategories.all.map((cat) {
                          return RideTypeCard(
                            category: cat,
                            isSelected:
                                provider.selectedCategory?.id == cat.id,
                            onTap: () => provider.selectCategory(cat),
                          );
                        }).toList(),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                      decoration: BoxDecoration(
                        color: BoltColors.surface,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 8,
                            offset: const Offset(0, -2),
                          ),
                        ],
                      ),
                      child: SafeArea(
                        top: false,
                        child: Column(
                          children: [
                            Row(
                              children: [
                                const PaymentSelector(),
                                const Spacer(),
                                TextButton.icon(
                                  onPressed: () {},
                                  icon: const Icon(
                                    Icons.local_offer_rounded,
                                    size: 16,
                                  ),
                                  label: const Text('Promo code'),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            BoltButton(
                              label: provider.selectedCategory != null
                                  ? 'Confirm ${provider.selectedCategory!.name} · €${provider.selectedCategory!.price.toStringAsFixed(2)}'
                                  : 'Select a ride',
                              onPressed: provider.selectedCategory != null
                                  ? () {
                                      provider.confirmRide();
                                      context.push('/finding-driver');
                                    }
                                  : null,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _RouteSummary extends StatelessWidget {
  final String pickup;
  final String destination;

  const _RouteSummary({
    required this.pickup,
    required this.destination,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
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
              height: 20,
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
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                pickup,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: BoltColors.textSecondary,
                    ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              Text(
                destination,
                style: Theme.of(context).textTheme.titleSmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
