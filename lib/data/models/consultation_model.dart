enum ConsultationType { chat, audioCall, videoCall }
enum ConsultationStatus { pending, scheduled, ongoing, completed, cancelled }

class ConsultationModel {
  final String id;
  final String userId;
  final String doctorId;
  final String? userName;
  final String? doctorName;
  final ConsultationType type;
  final ConsultationStatus status;
  final DateTime? scheduledAt;
  final DateTime? startedAt;
  final DateTime? endedAt;
  final int durationMinutes;
  final double amount;
  final bool isPaid;
  final String? paymentId;
  final String? notes;
  final String? prescription;
  final double? rating;
  final DateTime createdAt;
  final DateTime? updatedAt;

  ConsultationModel({
    required this.id,
    required this.userId,
    required this.doctorId,
    this.userName,
    this.doctorName,
    required this.type,
    required this.status,
    this.scheduledAt,
    this.startedAt,
    this.endedAt,
    required this.durationMinutes,
    required this.amount,
    this.isPaid = false,
    this.paymentId,
    this.notes,
    this.prescription,
    this.rating,
    required this.createdAt,
    this.updatedAt,
  });

  factory ConsultationModel.fromJson(Map<String, dynamic> json) {
    return ConsultationModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      doctorId: json['doctor_id'] as String,
      userName: json['user_name'] as String?,
      doctorName: json['doctor_name'] as String?,
      type: _consultationTypeFromString(json['type'] as String),
      status: _consultationStatusFromString(json['status'] as String),
      scheduledAt: json['scheduled_at'] != null
          ? DateTime.parse(json['scheduled_at'] as String)
          : null,
      startedAt: json['started_at'] != null
          ? DateTime.parse(json['started_at'] as String)
          : null,
      endedAt: json['ended_at'] != null
          ? DateTime.parse(json['ended_at'] as String)
          : null,
      durationMinutes: json['duration_minutes'] as int,
      amount: (json['amount'] as num).toDouble(),
      isPaid: json['is_paid'] as bool? ?? false,
      paymentId: json['payment_id'] as String?,
      notes: json['notes'] as String?,
      prescription: json['prescription'] as String?,
      rating: (json['rating'] as num?)?.toDouble(),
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
      'doctor_id': doctorId,
      'user_name': userName,
      'doctor_name': doctorName,
      'type': type.name,
      'status': status.name,
      'scheduled_at': scheduledAt?.toIso8601String(),
      'started_at': startedAt?.toIso8601String(),
      'ended_at': endedAt?.toIso8601String(),
      'duration_minutes': durationMinutes,
      'amount': amount,
      'is_paid': isPaid,
      'payment_id': paymentId,
      'notes': notes,
      'prescription': prescription,
      'rating': rating,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  static ConsultationType _consultationTypeFromString(String type) {
    switch (type.toLowerCase()) {
      case 'audio_call':
      case 'audiocall':
        return ConsultationType.audioCall;
      case 'video_call':
      case 'videocall':
        return ConsultationType.videoCall;
      default:
        return ConsultationType.chat;
    }
  }

  static ConsultationStatus _consultationStatusFromString(String status) {
    switch (status.toLowerCase()) {
      case 'scheduled':
        return ConsultationStatus.scheduled;
      case 'ongoing':
        return ConsultationStatus.ongoing;
      case 'completed':
        return ConsultationStatus.completed;
      case 'cancelled':
        return ConsultationStatus.cancelled;
      default:
        return ConsultationStatus.pending;
    }
  }

  ConsultationModel copyWith({
    String? id,
    String? userId,
    String? doctorId,
    String? userName,
    String? doctorName,
    ConsultationType? type,
    ConsultationStatus? status,
    DateTime? scheduledAt,
    DateTime? startedAt,
    DateTime? endedAt,
    int? durationMinutes,
    double? amount,
    bool? isPaid,
    String? paymentId,
    String? notes,
    String? prescription,
    double? rating,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ConsultationModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      doctorId: doctorId ?? this.doctorId,
      userName: userName ?? this.userName,
      doctorName: doctorName ?? this.doctorName,
      type: type ?? this.type,
      status: status ?? this.status,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      amount: amount ?? this.amount,
      isPaid: isPaid ?? this.isPaid,
      paymentId: paymentId ?? this.paymentId,
      notes: notes ?? this.notes,
      prescription: prescription ?? this.prescription,
      rating: rating ?? this.rating,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
