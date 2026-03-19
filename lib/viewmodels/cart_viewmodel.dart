// lib/viewmodels/cart_viewmodel.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/cart_item.dart';
import '../models/cart_summary.dart';
import '../repositories/cart_repository.dart';

// --- State ---
class CartState {
  final List<CartItem> items;
  final bool isLoading;
  final String? error;

  const CartState({
    this.items = const [],
    this.isLoading = false,
    this.error,
  });

  CartSummary get summary {
    double subtotal = 0;
    double discount = 0;
    for (final item in items) {
      subtotal += item.originalPrice * item.quantity;
      discount += (item.originalPrice - item.discountPrice) * item.quantity;
    }
    final total = subtotal - discount;
    return CartSummary(subtotal: subtotal, discount: discount, total: total);
  }

  CartState copyWith({
    List<CartItem>? items,
    bool? isLoading,
    String? error,
  }) {
    return CartState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// --- ViewModel ---
class CartViewModel extends StateNotifier<CartState> {
  final CartRepository _repository;

  CartViewModel(this._repository) : super(const CartState(isLoading: true)) {
    loadCart();
  }

  Future<void> loadCart() async {
    try {
      state = state.copyWith(isLoading: true);
      final items = await _repository.getCartItems();
      state = state.copyWith(items: items, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> increaseQuantity(CartItem item) async {
    if (item.id == null) return;
    final newQty = item.quantity + 1;
    await _repository.updateQuantity(item.id!, newQty);
    _updateItemInState(item.id!, newQty);
  }

  Future<void> decreaseQuantity(CartItem item) async {
    if (item.id == null) return;
    if (item.quantity <= 1) {
      await removeItem(item);
      return;
    }
    final newQty = item.quantity - 1;
    await _repository.updateQuantity(item.id!, newQty);
    _updateItemInState(item.id!, newQty);
  }

  Future<void> removeItem(CartItem item) async {
    if (item.id == null) return;
    await _repository.deleteItem(item.id!);
    state = state.copyWith(
      items: state.items.where((i) => i.id != item.id).toList(),
    );
  }

  void _updateItemInState(int id, int newQty) {
    state = state.copyWith(
      items: state.items
          .map((i) => i.id == id ? i.copyWith(quantity: newQty) : i)
          .toList(),
    );
  }
}

// --- Providers ---
final cartRepositoryProvider = Provider<CartRepository>((ref) {
  return CartRepository();
});

final cartViewModelProvider =
StateNotifierProvider<CartViewModel, CartState>((ref) {
  return CartViewModel(ref.read(cartRepositoryProvider));
});