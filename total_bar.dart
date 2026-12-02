import 'package:flutter/material.dart';
import '../models/burger_order.dart';

class TotalBar extends StatelessWidget {
  final BurgerOrder order;
  final VoidCallback onPlaceOrder;

  const TotalBar({super.key, required this.order, required this.onPlaceOrder});

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Total: \$${order.totalPrice.toStringAsFixed(2)}',
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),
                if (order.hasDiscount)
                  Text(
                    '10% off applied (-\$${order.discountAmount.toStringAsFixed(2)})',
                    style: const TextStyle(color: Colors.green, fontSize: 12),
                  ),
              ],
            ),
          ),
          ElevatedButton.icon(
            onPressed: onPlaceOrder,
            icon: const Icon(Icons.shopping_cart),
            label: const Text('Place Order'),
          ),
        ],
      ),
    );
  }
}
