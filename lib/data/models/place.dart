import 'package:flutter/material.dart';

class Place {
  final String id;
  final String name;
  final String address;
  final IconData icon;
  final PlaceType type;
  final double? latitude;
  final double? longitude;

  const Place({
    required this.id,
    required this.name,
    required this.address,
    required this.icon,
    this.type = PlaceType.other,
    this.latitude,
    this.longitude,
  });
}

enum PlaceType { home, work, recent, saved, other }
