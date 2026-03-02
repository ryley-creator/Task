class Order {
  final String orderId;
  final String status;
  final String? paymentUrl;

  Order({required this.orderId, required this.paymentUrl, required this.status});

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(orderId: json['order_id'], status: json['status'] ?? 'created', paymentUrl: json['payment_url']);
  }
}
