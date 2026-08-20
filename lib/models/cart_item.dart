class CartItem {
  final int id;
  final String name;
  final String description;
  final double price;
  final int quantity;
  final String imagePath;

  const CartItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.quantity,
    required this.imagePath,
  });

  CartItem copyWith({
    int? id,
    String? name,
    String? description,
    double? price,
    int? quantity,
    String? imagePath,
  }) {
    return CartItem(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      imagePath: imagePath ?? this.imagePath,
    );
  }
}