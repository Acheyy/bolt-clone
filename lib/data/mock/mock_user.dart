import '../models/user_profile.dart';

class MockUser {
  MockUser._();

  static const profile = UserProfile(
    id: 'u1',
    firstName: 'Alex',
    lastName: 'Johnson',
    phone: '+372 5123 4567',
    email: 'alex.johnson@email.com',
    rating: 4.85,
  );
}
