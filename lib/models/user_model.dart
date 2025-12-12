// lib/models/user_model.dart

class ApiService {
  bool success;
  Data? data;
  String? error;

  ApiService({
    required this.success,
    this.data,
    this.error,
  });

  factory ApiService.fromJson(Map<String, dynamic> json) {
    return ApiService(
      success: json['success'] as bool? ?? false,
      data: json['data'] != null
          ? Data.fromJson(json['data'] as Map<String, dynamic>)
          : null,
      error: json['error'] as String?,
    );
  }
}

class Data {
  User user;
  String message;

  Data({
    required this.user,
    required this.message,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      message: json['message'] as String? ?? '',
    );
  }
}

class User {
  int userId;
  String name;
  int age;
  String profession;
  String profileImage;

  User({
    required this.userId,
    required this.name,
    required this.age,
    required this.profession,
    required this.profileImage,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      // ✅ correct JSON keys
      userId: json['user_id'] as int,
      name: json['name'] as String,
      age: json['age'] as int,
      profession: json['profession'] as String,
      profileImage: json['profile_image'] as String,
    );
  }
}
