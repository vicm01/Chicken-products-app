class OrderItem {
  final int productId;
  final String productName;
  final String unit;
  final double unitPrice;
  final int quantity;

  OrderItem({
    required this.productId,
    required this.productName,
    required this.unit,
    required this.unitPrice,
    required this.quantity,
  });

  double get subtotal => unitPrice * quantity;

  Map<String, dynamic> toJson() => {
        "product_id": productId,
        "product_name": productName,
        "unit": unit,
        "unit_price": unitPrice,
        "quantity": quantity,
        "subtotal": subtotal,
      };
}