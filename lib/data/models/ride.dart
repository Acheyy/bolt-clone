import 'driver.dart';

class Ride {
  final String id;
  final String pickupAddress;
  final String destinationAddress;
  final DateTime dateTime;
  final double fare;
  final String categoryName;
  final RideStatus status;
  final Driver driver;
  final double? distanceKm;
  final int? durationMinutes;

  const Ride({
    required this.id,
    required this.pickupAddress,
    required this.destinationAddress,
    required this.dateTime,
    required this.fare,
    required this.categoryName,
    required this.status,
    required this.driver,
    this.distanceKm,
    this.durationMinutes,
  });
}

enum RideStatus {
  searching,
  driverAssigned,
  driverArrived,
  inProgress,
  completed,
  cancelled,
}
