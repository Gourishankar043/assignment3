import 'cart_item.dart';

final List<CartItem> cartItems = [
  const CartItem(
    id: 1,
    name: "Nike Air Max 270",
    description: "White/Black, Size 10",
    price: 150.00,
    quantity: 1,
    imagePath: "assets/images/shoe.png",
  ),

  const CartItem(
    id: 2,
    name: "Men's Graphic Hoodie",
    description: "Urban Threads, Navy, L",
    price: 65.00,
    quantity: 2,
    imagePath: "assets/images/hoodie.png",
  ),

  const CartItem(
    id: 3,
    name: "Ceramic Coffee Mug",
    description: "Handmade, Blue Glaze",
    price: 24.00,
    quantity: 3,
    imagePath: "assets/images/mug.png",
  ),

  const CartItem(
    id: 4,
    name: "Leather Backpack",
    description: "Fossil, Brown",
    price: 120.00,
    quantity: 2,
    imagePath: "assets/images/backpack.png",
  ),
];