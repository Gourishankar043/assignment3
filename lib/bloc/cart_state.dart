import '../models/cart_item.dart';

class CartState {
  final List<CartItem> cartItems;
  final double subtotal;
  final double shipping;
  final double tax;
  final double total;

  const CartState({
    required this.cartItems,
    required this.subtotal,
    required this.shipping,
    required this.tax,
    required this.total,
  });

  factory CartState.initial(List<CartItem> items) {
    double subtotal = 0;

    for (final item in items) {
      if (item.quantity == 0) {
        continue;
      }

      subtotal += item.price * item.quantity;
    }

    const shipping = 10.00;
    final tax = subtotal * 0.085;
    final total = subtotal + shipping + tax;

    return CartState(
      cartItems: items,
      subtotal: subtotal,
      shipping: shipping,
      tax: tax,
      total: total,
    );
  }

  CartState copyWith({
    List<CartItem>? cartItems,
    double? subtotal,
    double? shipping,
    double? tax,
    double? total,
  }) {
    return CartState(
      cartItems: cartItems ?? this.cartItems,
      subtotal: subtotal ?? this.subtotal,
      shipping: shipping ?? this.shipping,
      tax: tax ?? this.tax,
      total: total ?? this.total,
    );
  }
}