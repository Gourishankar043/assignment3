import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/cart_bloc.dart';
import '../bloc/cart_event.dart';
import '../models/cart_item.dart';
import 'quantity_button.dart';

class CartItemTile extends StatelessWidget {
final CartItem cartItem;

const CartItemTile({
super.key,
required this.cartItem,
});

@override
Widget build(BuildContext context) {
return Container(
margin: const EdgeInsets.symmetric(
horizontal: 16,
vertical: 10,
),
padding: const EdgeInsets.all(14),
decoration: BoxDecoration(
color: const Color(0xFFFFF8EE),
borderRadius: BorderRadius.circular(18),
boxShadow: [
BoxShadow(
color: Colors.brown.withOpacity(0.08),
blurRadius: 8,
spreadRadius: 1,
offset: const Offset(0, 4),
),
],
),
child: Row(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Container(
width: 90,
height: 90,
decoration: BoxDecoration(
color: const Color(0xFFF4E6D4),
borderRadius: BorderRadius.circular(16),
),
child: Padding(
padding: const EdgeInsets.all(10),
child: Image.asset(
cartItem.imagePath,
fit: BoxFit.contain,
),
),
),

const SizedBox(width: 20),

Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
children: [
Expanded(
child: Text(
cartItem.name,
maxLines: 1,
overflow: TextOverflow.ellipsis,
style: const TextStyle(
fontSize: 17,
fontWeight: FontWeight.bold,
color: Color(0xFF5D4037),
),
),
),

IconButton(
splashRadius: 18,
onPressed: () {
context.read<CartBloc>().add(
RemoveItem(cartItem.id),
);
},
icon: const Icon(
Icons.delete_forever_outlined,
color: Colors.redAccent,
),
),
],
),

const SizedBox(height: 4),

Text(
cartItem.description,
style: const TextStyle(
fontSize: 13,
color: Color(0xFF8D6E63),
),
),

const SizedBox(height: 10),

Text(
"₹${cartItem.price.toStringAsFixed(2)}",
style: const TextStyle(
fontSize: 18,
fontWeight: FontWeight.bold,
color: Color(0xFF2E7D32),
),
),

const SizedBox(height: 16),

Row(
children: [
QuantityButton(
quantity: cartItem.quantity,
onIncrement: () {
context.read<CartBloc>().add(
IncrementQuantity(cartItem.id),
);
},
onDecrement: () {
context.read<CartBloc>().add(
DecrementQuantity(cartItem.id),
);
},
),

const Spacer(),
  Text(
    "₹${(cartItem.price * cartItem.quantity).toStringAsFixed(2)}",
    style: const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: Color(0xFF00897B),
    ),
  ),
],
),
],
),
),
],
),
);
}
}