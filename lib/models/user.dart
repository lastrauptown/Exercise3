enum UserRole { client, seller, guest }

class User {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String address;
  final UserRole role;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.role,
  });
}
