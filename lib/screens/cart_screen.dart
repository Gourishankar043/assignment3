import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/cart_bloc.dart';
import '../bloc/cart_event.dart';
import '../bloc/cart_state.dart';
import '../bloc/theme_bloc.dart';
import '../bloc/theme_event.dart';
import '../widgets/cart_item_tile.dart';
import '../widgets/checkout_summary.dart';
import '../widgets/custom_app_bar.dart';
import 'success_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, state) {
        return Scaffold(
          appBar: CustomAppBar(
            itemCount: state.cartItems.length,
            onClear: () {
              context.read<CartBloc>().add(ClearCart());
            },
            onThemeToggle: () {
              context.read<ThemeBloc>().add(
                ToggleTheme(),
              );
            },
          ),

          body: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: state.cartItems.length,
                  itemBuilder: (context, index) {
                    return CartItemTile(
                      cartItem: state.cartItems[index],
                    );
                  },
                ),
              ),

              CheckoutSummary(
                subtotal: state.subtotal,
                shipping: state.shipping,
                tax: state.tax,
                total: state.total,
                onCheckout: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SuccessScreen(),
                    ),
                        (route) => false,
                  );
                },
              ),
            ],
          ),

          bottomNavigationBar: BottomNavigationBar(
            currentIndex: 2,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Colors.indigo,
            unselectedItemColor: Colors.grey,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                label: "Home",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.search),
                label: "Search",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart),
                label: "Cart",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                label: "Profile",
              ),
            ],
          ),
        );
      },
    );
  }
}