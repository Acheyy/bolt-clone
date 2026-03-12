import '../models/ride.dart';
import 'mock_drivers.dart';

class MockRides {
  MockRides._();

  static List<Ride> get history => [
        Ride(
          id: 'ride1',
          pickupAddress: 'Viru väljak 4, Tallinn',
          destinationAddress: 'Tallinn Airport',
          dateTime: DateTime.now().subtract(const Duration(hours: 2)),
          fare: 12.50,
          categoryName: 'Comfort',
          status: RideStatus.completed,
          driver: MockDrivers.all[0],
          distanceKm: 9.2,
          durationMinutes: 18,
        ),
        Ride(
          id: 'ride2',
          pickupAddress: 'Ülemiste City, Tallinn',
          destinationAddress: 'Telliskivi 60a, Tallinn',
          dateTime: DateTime.now().subtract(const Duration(days: 1)),
          fare: 6.80,
          categoryName: 'Bolt',
          status: RideStatus.completed,
          driver: MockDrivers.all[1],
          distanceKm: 4.5,
          durationMinutes: 12,
        ),
        Ride(
          id: 'ride3',
          pickupAddress: 'Solaris Centre, Tallinn',
          destinationAddress: 'Pirita Beach',
          dateTime: DateTime.now().subtract(const Duration(days: 3)),
          fare: 8.90,
          categoryName: 'Bolt',
          status: RideStatus.completed,
          driver: MockDrivers.all[2],
          distanceKm: 7.1,
          durationMinutes: 15,
        ),
        Ride(
          id: 'ride4',
          pickupAddress: 'Balti Jaam, Tallinn',
          destinationAddress: 'Kadriorg Park',
          dateTime: DateTime.now().subtract(const Duration(days: 5)),
          fare: 5.20,
          categoryName: 'Bolt Go',
          status: RideStatus.completed,
          driver: MockDrivers.all[3],
          distanceKm: 3.3,
          durationMinutes: 10,
        ),
        Ride(
          id: 'ride5',
          pickupAddress: 'Viru väljak 4, Tallinn',
          destinationAddress: 'Rocca al Mare',
          dateTime: DateTime.now().subtract(const Duration(days: 7)),
          fare: 9.40,
          categoryName: 'Bolt',
          status: RideStatus.cancelled,
          driver: MockDrivers.all[0],
          distanceKm: 8.0,
          durationMinutes: 20,
        ),
      ];
}
