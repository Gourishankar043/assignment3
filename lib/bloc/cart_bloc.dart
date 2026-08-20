import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/cart_item.dart';
import '../models/dummy_cart.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartState.initial(List.from(cartItems))) {
    on<IncrementQuantity>(_incrementQuantity);
    on<DecrementQuantity>(_decrementQuantity);
    on<RemoveItem>(_removeItem);
    on<ClearCart>(_clearCart);
  }

  void _incrementQuantity(
      IncrementQuantity event,
      Emitter<CartState> emit,
      ) {
    final updatedItems = state.cartItems.map((item) {
      if (item.id == event.itemId) {
        return item.copyWith(
          quantity: item.quantity + 1,
        );
      }
      return item;
    }).toList();

    emit(CartState.initial(updatedItems));
  }

  void _decrementQuantity(
      DecrementQuantity event,
      Emitter<CartState> emit,
      ) {
    final updatedItems = state.cartItems.map((item) {
      if (item.id == event.itemId) {
        return item.copyWith(
          quantity: item.quantity > 0
              ? item.quantity - 1
              : 0,
        );
      }
      return item;
    }).toList();

    emit(CartState.initial(updatedItems));
  }

  void _removeItem(
      RemoveItem event,
      Emitter<CartState> emit,
      ) {
    final updatedItems = state.cartItems.where((item) {
      return item.id != event.itemId;
    }).toList();

    emit(CartState.initial(updatedItems));
  }

  void _clearCart(
      ClearCart event,
      Emitter<CartState> emit,
      ) {
    emit(CartState.initial([]));
  }
}