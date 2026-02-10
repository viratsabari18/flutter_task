class User {
  final String firstName;
  final String lastName;
  final String email;
  final String username;
  final String phone;
  final String image;

  User({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.username,
    required this.phone,
    required this.image,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      firstName: json['firstName'] ?? "",
      lastName: json['lastName'] ?? "",
      email: json['email'] ?? "",
      username: json['username'] ?? "",
      phone: json['phone'] ?? "",
      image: json['image'] ?? "",
    );
  }
}
