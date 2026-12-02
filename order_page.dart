import 'package:flutter/material.dart';
import '../models/burger_order.dart';

/// Order summary page: opened with Navigator.push from HomePage.
/// Returns true (Confirm) or false (Cancel) using Navigator.pop.
class OrderPage extends StatelessWidget {
  final BurgerOrder order;

  const OrderPage({super.key, required this.order});

  Widget _row(String label, String value) {
    return ListTile(
      dense: true,
      title: Text(label),
      trailing: Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final extras = order.extras.isEmpty ? 'None' : order.extras.join(', ');
    final allergens =
        order.allergens.isEmpty ? 'None' : order.allergens.join(', ');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Summary'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Card(
            child: Column(
              children: [
                _row('Bread', order.bread),
                _row('Meat', order.meat),
                _row('Extras', extras),
                _row('Spice', order.spiceLabel),
                _row('Drink', order.drink),
                const Divider(),
                _row('Calories', '${order.totalCalories} cal'),
                _row('Allergens', allergens),
                const Divider(),
                _row('Subtotal', '\$${order.subtotal.toStringAsFixed(2)}'),
                if (order.hasDiscount)
                  _row('Discount (10%)',
                      '-\$${order.discountAmount.toStringAsFixed(2)}'),
                _row('Total', '\$${order.totalPrice.toStringAsFixed(2)}'),
              ],
            ),
          ),
          if (order.containsPork)
            const Padding(
              padding: EdgeInsets.only(top: 8),
              child: Text('⚠️ Contains Pork',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.red, fontWeight: FontWeight.bold)),
            ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).pop(false),
                  icon: const Icon(Icons.navigate_before),
                  label: const Text('Cancel'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.of(context).pop(true),
                  icon: const Icon(Icons.check),
                  label: const Text('Confirm'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
