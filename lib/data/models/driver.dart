class Driver {
  final String id;
  final String name;
  final double rating;
  final int totalRides;
  final String carModel;
  final String carColor;
  final String licensePlate;
  final String photoUrl;

  const Driver({
    required this.id,
    required this.name,
    required this.rating,
    required this.totalRides,
    required this.carModel,
    required this.carColor,
    required this.licensePlate,
    this.photoUrl = '',
  });
}
