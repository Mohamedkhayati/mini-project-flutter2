class User {
  final String username;
  final String email;
  final String? password;

  User({required this.username, required this.email, this.password});

  factory User.fromJson(Map<String, dynamic> json) => User(
      username: json['username'],
      email: json['email']
  );
}
