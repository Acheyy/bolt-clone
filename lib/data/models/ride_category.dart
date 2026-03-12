import 'package:flutter/material.dart';

class RideCategory {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final double price;
  final int etaMinutes;
  final int capacity;
  final bool isPromoted;

  const RideCategory({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.price,
    required this.etaMinutes,
    required this.capacity,
    this.isPromoted = false,
  });
}
