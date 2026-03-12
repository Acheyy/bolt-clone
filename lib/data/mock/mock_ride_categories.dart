import 'package:flutter/material.dart';
import '../models/ride_category.dart';

class MockRideCategories {
  MockRideCategories._();

  static const List<RideCategory> all = [
    RideCategory(
      id: 'bolt',
      name: 'Bolt',
      description: 'Everyday rides',
      icon: Icons.directions_car_rounded,
      price: 5.50,
      etaMinutes: 3,
      capacity: 4,
    ),
    RideCategory(
      id: 'bolt_go',
      name: 'Bolt Go',
      description: 'Most affordable',
      icon: Icons.directions_car_filled_outlined,
      price: 3.90,
      etaMinutes: 5,
      capacity: 4,
      isPromoted: true,
    ),
    RideCategory(
      id: 'comfort',
      name: 'Comfort',
      description: 'Spacious & comfy',
      icon: Icons.airline_seat_recline_extra_rounded,
      price: 8.20,
      etaMinutes: 4,
      capacity: 4,
    ),
    RideCategory(
      id: 'xl',
      name: 'XL',
      description: 'For larger groups',
      icon: Icons.directions_bus_rounded,
      price: 11.50,
      etaMinutes: 7,
      capacity: 6,
    ),
    RideCategory(
      id: 'premium',
      name: 'Premium',
      description: 'High-class rides',
      icon: Icons.star_rounded,
      price: 15.00,
      etaMinutes: 6,
      capacity: 4,
    ),
    RideCategory(
      id: 'electric',
      name: 'Electric',
      description: 'Eco-friendly rides',
      icon: Icons.electric_car_rounded,
      price: 6.80,
      etaMinutes: 5,
      capacity: 4,
    ),
  ];
}
