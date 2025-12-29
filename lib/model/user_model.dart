class UserModel {
  final String name;
  final String email;
  final String role;

  UserModel({required this.name, required this.email, required this.role});

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'role': role,
      'createdAt': DateTime.now().toIso8601String(),
    };
  }
}
