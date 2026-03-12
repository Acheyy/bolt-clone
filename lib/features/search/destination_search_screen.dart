import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/theme/bolt_colors.dart';
import '../../data/mock/mock_places.dart';
import '../../data/models/place.dart';
import '../../shared/providers/ride_provider.dart';

class DestinationSearchScreen extends StatefulWidget {
  const DestinationSearchScreen({super.key});

  @override
  State<DestinationSearchScreen> createState() =>
      _DestinationSearchScreenState();
}

class _DestinationSearchScreenState extends State<DestinationSearchScreen> {
  final _pickupController = TextEditingController(text: 'Current location');
  final _destinationController = TextEditingController();
  final _destinationFocus = FocusNode();
  List<Place> _filteredSuggestions = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _destinationFocus.requestFocus();
    });
    _destinationController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    final query = _destinationController.text.toLowerCase();
    if (query.isEmpty) {
      setState(() => _filteredSuggestions = []);
      return;
    }
    setState(() {
      _filteredSuggestions = MockPlaces.searchSuggestions
          .where((p) =>
              p.name.toLowerCase().contains(query) ||
              p.address.toLowerCase().contains(query))
          .toList();
    });
  }

  void _selectDestination(Place place) {
    final provider = context.read<RideProvider>();
    provider.setPickup(const Place(
      id: 'current',
      name: 'Current location',
      address: 'Viru väljak, Tallinn',
      icon: Icons.my_location_rounded,
    ));
    provider.setDestination(place);
    context.push('/ride-selection');
  }

  @override
  void dispose() {
    _pickupController.dispose();
    _destinationController.dispose();
    _destinationFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BoltColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(8, 8, 16, 16),
              decoration: BoxDecoration(
                color: BoltColors.surface,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_rounded),
                        onPressed: () => context.pop(),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Plan your ride',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.only(left: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Column(
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: BoltColors.primary,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: BoltColors.primary,
                                    width: 2,
                                  ),
                                ),
                              ),
                              Container(
                                width: 2,
                                height: 28,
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
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            children: [
                              _SearchField(
                                controller: _pickupController,
                                hint: 'Pickup location',
                                prefixColor: BoltColors.primary,
                              ),
                              const SizedBox(height: 8),
                              _SearchField(
                                controller: _destinationController,
                                focusNode: _destinationFocus,
                                hint: 'Where to?',
                                prefixColor: BoltColors.dark,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8),
                children: [
                  if (_filteredSuggestions.isNotEmpty) ...[
                    _SectionHeader(title: 'Suggestions'),
                    ..._filteredSuggestions.map((place) => _PlaceTile(
                          place: place,
                          onTap: () => _selectDestination(place),
                        )),
                    const Divider(indent: 64),
                  ],
                  if (_destinationController.text.isEmpty) ...[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
                      child: GestureDetector(
                        onTap: () {
                          _selectDestination(MockPlaces.searchSuggestions.first);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 14),
                          decoration: BoxDecoration(
                            color: BoltColors.surfaceVariant,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.map_rounded,
                                color: BoltColors.primary,
                                size: 20,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                'Set location on map',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      color: BoltColors.primary,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    _SectionHeader(title: 'Saved places'),
                    _PlaceTile(
                      place: MockPlaces.home,
                      onTap: () => _selectDestination(MockPlaces.home),
                    ),
                    _PlaceTile(
                      place: MockPlaces.work,
                      onTap: () => _selectDestination(MockPlaces.work),
                    ),
                    const Divider(indent: 64),
                    _SectionHeader(title: 'Recent'),
                    ...MockPlaces.recentSearches.map((place) => _PlaceTile(
                          place: place,
                          onTap: () => _selectDestination(place),
                        )),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode? focusNode;
  final String hint;
  final Color prefixColor;

  const _SearchField({
    required this.controller,
    this.focusNode,
    required this.hint,
    required this.prefixColor,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      focusNode: focusNode,
      style: Theme.of(context).textTheme.bodyMedium,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: BoltColors.surfaceVariant,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        suffixIcon: controller.text.isNotEmpty
            ? IconButton(
                icon: const Icon(Icons.close_rounded, size: 18),
                onPressed: () => controller.clear(),
              )
            : null,
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: BoltColors.textTertiary,
              letterSpacing: 0.5,
            ),
      ),
    );
  }
}

class _PlaceTile extends StatelessWidget {
  final Place place;
  final VoidCallback onTap;

  const _PlaceTile({required this.place, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: BoltColors.surfaceVariant,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          place.icon,
          color: BoltColors.textSecondary,
          size: 20,
        ),
      ),
      title: Text(
        place.name,
        style: Theme.of(context).textTheme.titleSmall,
      ),
      subtitle: Text(
        place.address,
        style: Theme.of(context).textTheme.bodySmall,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
    );
  }
}
