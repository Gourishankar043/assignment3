abstract class CartEvent {}

class IncrementQuantity extends CartEvent {
  final int itemId;

  IncrementQuantity(this.itemId);
}

class DecrementQuantity extends CartEvent {
  final int itemId;

  DecrementQuantity(this.itemId);
}

class RemoveItem extends CartEvent {
  final int itemId;

  RemoveItem(this.itemId);
}

class ClearCart extends CartEvent {}