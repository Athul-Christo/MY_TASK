// lib/models/user_model.dart

/// 1. Renamed 'ApiService' to 'UserResponse' so it clearly indicates it is a response model.
class UserResponse {
  bool success;
  UserDataWrapper?
      data; // 2. Renamed 'Data' to 'UserDataWrapper' to avoid generic names
  String? error;

  UserResponse({
    required this.success,
    this.data,
    this.error,
  });

  factory UserResponse.fromJson(Map<String, dynamic> json) {
    return UserResponse(
      // 3. Handle null safely
      success: json['success'] as bool? ?? false,
      data: json['data'] != null
          ? UserDataWrapper.fromJson(json['data'] as Map<String, dynamic>)
          : null,
      error: json['error'] as String?,
    );
  }
}

/// Renamed from 'Data' to 'UserDataWrapper'
class UserDataWrapper {
  User user;
  String message;

  UserDataWrapper({
    required this.user,
    required this.message,
  });

  factory UserDataWrapper.fromJson(Map<String, dynamic> json) {
    return UserDataWrapper(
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
      // 4. SAFELY parse numbers. If API sends "1" (string) or null, this won't crash. [cite: 392]
      userId: int.tryParse(json['user_id'].toString()) ?? 0,
      name: json['name'] as String? ?? 'Unknown',
      age: int.tryParse(json['age'].toString()) ?? 0,
      profession: json['profession'] as String? ?? 'Unknown',
      profileImage: json['profile_image'] as String? ?? '',
    );
  }
}
