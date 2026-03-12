class UserProfile {
  final String id;
  final String firstName;
  final String lastName;
  final String phone;
  final String email;
  final double rating;
  final String? photoUrl;

  const UserProfile({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.email,
    required this.rating,
    this.photoUrl,
  });

  String get fullName => '$firstName $lastName';
  String get initials => '${firstName[0]}${lastName[0]}';
}
