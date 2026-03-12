import '../models/driver.dart';

class MockDrivers {
  MockDrivers._();

  static const List<Driver> all = [
    Driver(
      id: 'd1',
      name: 'Marius K.',
      rating: 4.92,
      totalRides: 2847,
      carModel: 'Toyota Camry',
      carColor: 'Silver',
      licensePlate: '123 ABC',
    ),
    Driver(
      id: 'd2',
      name: 'Elena R.',
      rating: 4.88,
      totalRides: 1523,
      carModel: 'Volkswagen Passat',
      carColor: 'Black',
      licensePlate: '456 DEF',
    ),
    Driver(
      id: 'd3',
      name: 'Andrei P.',
      rating: 4.95,
      totalRides: 4210,
      carModel: 'BMW 5 Series',
      carColor: 'Dark Blue',
      licensePlate: '789 GHI',
    ),
    Driver(
      id: 'd4',
      name: 'Sofia M.',
      rating: 4.78,
      totalRides: 892,
      carModel: 'Škoda Octavia',
      carColor: 'White',
      licensePlate: '321 JKL',
    ),
  ];

  static Driver get random => all[DateTime.now().second % all.length];
}
