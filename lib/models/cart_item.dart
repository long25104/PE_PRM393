// lib/models/cart_item.dart

class CartItem {
  final int? id;
  final String productId;
  final String name;
  final double originalPrice;
  final double discountPrice;
  final String imagePath;
  int quantity;

  CartItem({
    this.id,
    required this.productId,
    required this.name,
    required this.originalPrice,
    required this.discountPrice,
    required this.imagePath,
    required this.quantity,
  });

  double get subtotal => discountPrice * quantity;
  double get discount => (originalPrice - discountPrice) * quantity;

  CartItem copyWith({
    int? id,
    String? productId,
    String? name,
    double? originalPrice,
    double? discountPrice,
    String? imagePath,
    int? quantity,
  }) {
    return CartItem(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      name: name ?? this.name,
      originalPrice: originalPrice ?? this.originalPrice,
      discountPrice: discountPrice ?? this.discountPrice,
      imagePath: imagePath ?? this.imagePath,
      quantity: quantity ?? this.quantity,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'product_id': productId,
      'name': name,
      'original_price': originalPrice,
      'discount_price': discountPrice,
      'image_path': imagePath,
      'quantity': quantity,
    };
  }

  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      id: map['id'] as int?,
      productId: map['product_id'] as String,
      name: map['name'] as String,
      originalPrice: (map['original_price'] as num).toDouble(),
      discountPrice: (map['discount_price'] as num).toDouble(),
      imagePath: map['image_path'] as String,
      quantity: map['quantity'] as int,
    );
  }
}