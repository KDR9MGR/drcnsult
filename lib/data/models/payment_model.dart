enum PaymentStatus { pending, processing, completed, failed, refunded }
enum PaymentMethod { razorpay, stripe, wallet }

class PaymentModel {
  final String id;
  final String userId;
  final String? consultationId;
  final double amount;
  final PaymentStatus status;
  final PaymentMethod method;
  final String? transactionId;
  final String? orderId;
  final String? receipt;
  final String? failureReason;
  final DateTime createdAt;
  final DateTime? updatedAt;

  PaymentModel({
    required this.id,
    required this.userId,
    this.consultationId,
    required this.amount,
    required this.status,
    required this.method,
    this.transactionId,
    this.orderId,
    this.receipt,
    this.failureReason,
    required this.createdAt,
    this.updatedAt,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      consultationId: json['consultation_id'] as String?,
      amount: (json['amount'] as num).toDouble(),
      status: _paymentStatusFromString(json['status'] as String),
      method: _paymentMethodFromString(json['method'] as String),
      transactionId: json['transaction_id'] as String?,
      orderId: json['order_id'] as String?,
      receipt: json['receipt'] as String?,
      failureReason: json['failure_reason'] as String?,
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
      'consultation_id': consultationId,
      'amount': amount,
      'status': status.name,
      'method': method.name,
      'transaction_id': transactionId,
      'order_id': orderId,
      'receipt': receipt,
      'failure_reason': failureReason,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  static PaymentStatus _paymentStatusFromString(String status) {
    switch (status.toLowerCase()) {
      case 'processing':
        return PaymentStatus.processing;
      case 'completed':
        return PaymentStatus.completed;
      case 'failed':
        return PaymentStatus.failed;
      case 'refunded':
        return PaymentStatus.refunded;
      default:
        return PaymentStatus.pending;
    }
  }

  static PaymentMethod _paymentMethodFromString(String method) {
    switch (method.toLowerCase()) {
      case 'stripe':
        return PaymentMethod.stripe;
      case 'wallet':
        return PaymentMethod.wallet;
      default:
        return PaymentMethod.razorpay;
    }
  }

  PaymentModel copyWith({
    String? id,
    String? userId,
    String? consultationId,
    double? amount,
    PaymentStatus? status,
    PaymentMethod? method,
    String? transactionId,
    String? orderId,
    String? receipt,
    String? failureReason,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PaymentModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      consultationId: consultationId ?? this.consultationId,
      amount: amount ?? this.amount,
      status: status ?? this.status,
      method: method ?? this.method,
      transactionId: transactionId ?? this.transactionId,
      orderId: orderId ?? this.orderId,
      receipt: receipt ?? this.receipt,
      failureReason: failureReason ?? this.failureReason,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
