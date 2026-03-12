import 'package:flutter/material.dart';
import '../../../core/theme/bolt_colors.dart';

class CategoryChips extends StatelessWidget {
  const CategoryChips({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: const [
          _Chip(label: 'Ride', icon: Icons.directions_car_rounded, isActive: true),
          SizedBox(width: 8),
          _Chip(label: 'Rental', icon: Icons.car_rental_rounded, isActive: false),
          SizedBox(width: 8),
          _Chip(label: 'Scooters', icon: Icons.electric_scooter_rounded, isActive: false),
          SizedBox(width: 8),
          _Chip(label: 'Food', icon: Icons.restaurant_rounded, isActive: false),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isActive;

  const _Chip({
    required this.label,
    required this.icon,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: isActive ? BoltColors.primary : BoltColors.surface,
        borderRadius: BorderRadius.circular(22),
        border: isActive
            ? null
            : Border.all(color: BoltColors.divider),
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: BoltColors.primary.withValues(alpha: 0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 18,
            color: isActive ? Colors.white : BoltColors.textTertiary,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isActive ? Colors.white : BoltColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }
}
