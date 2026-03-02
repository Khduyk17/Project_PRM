class ShopOrder {
  final String id;
  final List<dynamic> items; // Sẽ chứa Map json hoặc obj tùy cách lưu
  final String status;
  final DateTime createdAt;
  final String shippingAddress;
  final String paymentMethod;
  final double total;

  ShopOrder({
    required this.id,
    required this.items,
    required this.status,
    required this.createdAt,
    required this.shippingAddress,
    required this.paymentMethod,
    required this.total,
  });
}
