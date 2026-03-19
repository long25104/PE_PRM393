// lib/models/cart_summary.dart

class CartSummary {
  final double subtotal;
  final double discount;
  final double total;

  const CartSummary({
    required this.subtotal,
    required this.discount,
    required this.total,
  });

  factory CartSummary.empty() =>
      const CartSummary(subtotal: 0, discount: 0, total: 0);
}