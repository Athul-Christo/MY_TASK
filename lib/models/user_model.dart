class User {
  final int id;
  final String name;
  final int age;
  final String profession;
  final String profileImageUrl;

  User({
    required this.id,
    required this.name,
    required this.age,
    required this.profession,
    required this.profileImageUrl,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['user_id'] ?? json['user id'] ?? 0,
      name: json['name'] ?? 'Unknown',
      age: json['age'] ?? 0,
      profession: json['profession'] ?? 'N/A',
      profileImageUrl: json['profile_image'] ?? json['profile image'] ?? '',
    );
  }
}
