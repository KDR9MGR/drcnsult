enum UserType { free, premium, doctor }

class UserModel {
  final String id;
  final String email;
  final String name;
  final String? phoneNumber;
  final String? profileImage;
  final int? age;
  final String? gender;
  final UserType userType;
  final List<String>? medicalInterests;
  final bool isActive;
  final DateTime createdAt;
  final DateTime? updatedAt;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    this.phoneNumber,
    this.profileImage,
    this.age,
    this.gender,
    this.userType = UserType.free,
    this.medicalInterests,
    this.isActive = true,
    required this.createdAt,
    this.updatedAt,
  });

  bool get isPremium => userType == UserType.premium;
  bool get isDoctor => userType == UserType.doctor;
  bool get isFree => userType == UserType.free;

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      phoneNumber: json['phone_number'] as String?,
      profileImage: json['profile_image'] as String?,
      age: json['age'] as int?,
      gender: json['gender'] as String?,
      userType: _userTypeFromString(json['user_type'] as String?),
      medicalInterests: (json['medical_interests'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      isActive: json['is_active'] as bool? ?? true,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'phone_number': phoneNumber,
      'profile_image': profileImage,
      'age': age,
      'gender': gender,
      'user_type': userType.name,
      'medical_interests': medicalInterests,
      'is_active': isActive,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  UserModel copyWith({
    String? id,
    String? email,
    String? name,
    String? phoneNumber,
    String? profileImage,
    int? age,
    String? gender,
    UserType? userType,
    List<String>? medicalInterests,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profileImage: profileImage ?? this.profileImage,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      userType: userType ?? this.userType,
      medicalInterests: medicalInterests ?? this.medicalInterests,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  static UserType _userTypeFromString(String? type) {
    switch (type?.toLowerCase()) {
      case 'premium':
        return UserType.premium;
      case 'doctor':
        return UserType.doctor;
      default:
        return UserType.free;
    }
  }
}
