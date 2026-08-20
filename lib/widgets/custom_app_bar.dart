import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final int itemCount;
  final VoidCallback onClear;
  final VoidCallback onThemeToggle;

  const CustomAppBar({
    super.key,
    required this.itemCount,
    required this.onClear,
    required this.onThemeToggle,
  });

  @override
  Size get preferredSize => const Size.fromHeight(80);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 80,
      elevation: 0,

      leading: IconButton(
        onPressed: () {
          Navigator.pop(context);
        },
        icon: const Icon(Icons.arrow_back_ios_new),
      ),

      title: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Your Cart",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          Text(
            "$itemCount Items",
            style: const TextStyle(
              fontSize: 13,
              color: Colors.grey,
            ),
          ),
        ],
      ),

      actions: [

        IconButton(
          onPressed: onThemeToggle,
          icon: const Icon(Icons.dark_mode_outlined),
        ),

        TextButton(
          onPressed: onClear,
          child: const Text(
            "Clear All",
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        const SizedBox(width: 8),
      ],
    );
  }
}