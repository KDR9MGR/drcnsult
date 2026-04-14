import 'package:drcnsult/data/models/payment_model.dart';

/// Abstract Payment Service
/// This can be implemented for different payment gateways (Razorpay, Stripe, etc.)
abstract class PaymentService {
  /// Initialize payment gateway
  Future<void> initialize();

  /// Create a payment order
  Future<PaymentOrder> createOrder({
    required double amount,
    required String currency,
    Map<String, dynamic>? metadata,
  });

  /// Process payment
  Future<PaymentResult> processPayment({
    required PaymentOrder order,
    required PaymentMethod method,
  });

  /// Verify payment
  Future<bool> verifyPayment({
    required String orderId,
    required String paymentId,
    String? signature,
  });

  /// Refund payment
  Future<bool> refundPayment({
    required String paymentId,
    required double amount,
  });

  /// Get payment details
  Future<PaymentModel?> getPaymentDetails(String paymentId);
}

/// Payment Order Model
class PaymentOrder {
  final String orderId;
  final double amount;
  final String currency;
  final Map<String, dynamic>? metadata;

  PaymentOrder({
    required this.orderId,
    required this.amount,
    required this.currency,
    this.metadata,
  });
}

/// Payment Result Model
class PaymentResult {
  final bool success;
  final String? paymentId;
  final String? transactionId;
  final String? errorMessage;
  final Map<String, dynamic>? data;

  PaymentResult({
    required this.success,
    this.paymentId,
    this.transactionId,
    this.errorMessage,
    this.data,
  });

  factory PaymentResult.success({
    required String paymentId,
    String? transactionId,
    Map<String, dynamic>? data,
  }) {
    return PaymentResult(
      success: true,
      paymentId: paymentId,
      transactionId: transactionId,
      data: data,
    );
  }

  factory PaymentResult.failure({
    required String errorMessage,
  }) {
    return PaymentResult(
      success: false,
      errorMessage: errorMessage,
    );
  }
}

/// Example Razorpay Implementation (commented out)
///
/// class RazorpayPaymentService implements PaymentService {
///   late Razorpay _razorpay;
///
///   @override
///   Future<void> initialize() async {
///     _razorpay = Razorpay();
///     _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
///     _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
///     _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
///   }
///
///   @override
///   Future<PaymentOrder> createOrder({
///     required double amount,
///     required String currency,
///     Map<String, dynamic>? metadata,
///   }) async {
///     // Call your backend to create Razorpay order
///     final response = await apiService.post('payments/create-order', body: {
///       'amount': amount,
///       'currency': currency,
///       ...?metadata,
///     });
///
///     return PaymentOrder(
///       orderId: response['order_id'],
///       amount: amount,
///       currency: currency,
///       metadata: metadata,
///     );
///   }
///
///   @override
///   Future<PaymentResult> processPayment({
///     required PaymentOrder order,
///     required PaymentMethod method,
///   }) async {
///     var options = {
///       'key': 'YOUR_RAZORPAY_KEY',
///       'amount': (order.amount * 100).toInt(),
///       'currency': order.currency,
///       'name': 'DrConsult',
///       'order_id': order.orderId,
///       'prefill': {
///         'contact': '1234567890',
///         'email': 'test@test.com'
///       }
///     };
///
///     _razorpay.open(options);
///
///     // Wait for payment result
///     // In real implementation, use Completer or callback
///     return PaymentResult.success(paymentId: 'pay_xxx');
///   }
///
///   void _handlePaymentSuccess(PaymentSuccessResponse response) {
///     // Handle success
///   }
///
///   void _handlePaymentError(PaymentFailureResponse response) {
///     // Handle error
///   }
///
///   void _handleExternalWallet(ExternalWalletResponse response) {
///     // Handle external wallet
///   }
///
///   @override
///   Future<bool> verifyPayment({
///     required String orderId,
///     required String paymentId,
///     String? signature,
///   }) async {
///     // Verify payment with your backend
///     final response = await apiService.post('payments/verify', body: {
///       'order_id': orderId,
///       'payment_id': paymentId,
///       'signature': signature,
///     });
///
///     return response['verified'] == true;
///   }
///
///   @override
///   Future<bool> refundPayment({
///     required String paymentId,
///     required double amount,
///   }) async {
///     // Call your backend to process refund
///     return true;
///   }
///
///   @override
///   Future<PaymentModel?> getPaymentDetails(String paymentId) async {
///     // Get payment details from backend
///     return null;
///   }
/// }
