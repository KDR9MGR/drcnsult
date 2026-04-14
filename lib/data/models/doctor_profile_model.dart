class DoctorProfileModel {
  final String id;
  final String userId;
  final String specialization;
  final String qualification;
  final int experienceYears;
  final String? bio;
  final String? licenseNumber;
  final double? rating;
  final int? totalConsultations;
  final int hourlyRate;
  final bool isAvailable;
  final List<String>? availableDays;
  final String? availableTimeStart;
  final String? availableTimeEnd;
  final DateTime createdAt;
  final DateTime? updatedAt;

  DoctorProfileModel({
    required this.id,
    required this.userId,
    required this.specialization,
    required this.qualification,
    required this.experienceYears,
    this.bio,
    this.licenseNumber,
    this.rating,
    this.totalConsultations,
    required this.hourlyRate,
    this.isAvailable = true,
    this.availableDays,
    this.availableTimeStart,
    this.availableTimeEnd,
    required this.createdAt,
    this.updatedAt,
  });

  factory DoctorProfileModel.fromJson(Map<String, dynamic> json) {
    return DoctorProfileModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      specialization: json['specialization'] as String,
      qualification: json['qualification'] as String,
      experienceYears: json['experience_years'] as int,
      bio: json['bio'] as String?,
      licenseNumber: json['license_number'] as String?,
      rating: (json['rating'] as num?)?.toDouble(),
      totalConsultations: json['total_consultations'] as int?,
      hourlyRate: json['hourly_rate'] as int,
      isAvailable: json['is_available'] as bool? ?? true,
      availableDays: (json['available_days'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      availableTimeStart: json['available_time_start'] as String?,
      availableTimeEnd: json['available_time_end'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'specialization': specialization,
      'qualification': qualification,
      'experience_years': experienceYears,
      'bio': bio,
      'license_number': licenseNumber,
      'rating': rating,
      'total_consultations': totalConsultations,
      'hourly_rate': hourlyRate,
      'is_available': isAvailable,
      'available_days': availableDays,
      'available_time_start': availableTimeStart,
      'available_time_end': availableTimeEnd,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  DoctorProfileModel copyWith({
    String? id,
    String? userId,
    String? specialization,
    String? qualification,
    int? experienceYears,
    String? bio,
    String? licenseNumber,
    double? rating,
    int? totalConsultations,
    int? hourlyRate,
    bool? isAvailable,
    List<String>? availableDays,
    String? availableTimeStart,
    String? availableTimeEnd,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DoctorProfileModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      specialization: specialization ?? this.specialization,
      qualification: qualification ?? this.qualification,
      experienceYears: experienceYears ?? this.experienceYears,
      bio: bio ?? this.bio,
      licenseNumber: licenseNumber ?? this.licenseNumber,
      rating: rating ?? this.rating,
      totalConsultations: totalConsultations ?? this.totalConsultations,
      hourlyRate: hourlyRate ?? this.hourlyRate,
      isAvailable: isAvailable ?? this.isAvailable,
      availableDays: availableDays ?? this.availableDays,
      availableTimeStart: availableTimeStart ?? this.availableTimeStart,
      availableTimeEnd: availableTimeEnd ?? this.availableTimeEnd,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
