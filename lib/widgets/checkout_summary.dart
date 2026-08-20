import 'package:flutter/material.dart';

class CheckoutSummary extends StatelessWidget {
  final double subtotal;
  final double shipping;
  final double tax;
  final double total;
  final VoidCallback onCheckout;

  const CheckoutSummary({
    super.key,
    required this.subtotal,
    required this.shipping,
    required this.tax,
    required this.total,
    required this.onCheckout,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildRow(
            "Subtotal",
            "\$${subtotal.toStringAsFixed(2)}",
          ),

          const SizedBox(height: 10),

          _buildRow(
            "Shipping",
            shipping == 0
                ? "Free"
                : "\$${shipping.toStringAsFixed(2)}",
          ),

          const SizedBox(height: 10),

          _buildRow(
            "Tax",
            "\$${tax.toStringAsFixed(2)}",
          ),

          const Divider(height: 25),

          _buildRow(
            "Total",
            "\$${total.toStringAsFixed(2)}",
            isTotal: true,
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: onCheckout,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Proceed to Checkout",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(
      String title,
      String value, {
        bool isTotal = false,
      }) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isTotal ? 18 : 15,
            fontWeight:
            isTotal ? FontWeight.bold : FontWeight.w500,
          ),
        ),

        const Spacer(),

        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 18 : 15,
            fontWeight:
            isTotal ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}