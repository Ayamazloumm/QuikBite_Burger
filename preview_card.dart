import 'package:flutter/material.dart';
import '../models/burger_order.dart';

/// Shows a live emoji "drawing" of the burger + price + calories + allergens.
class PreviewCard extends StatelessWidget {
  final BurgerOrder order;
  const PreviewCard({super.key, required this.order});

  String get _meatEmoji {
    switch (order.meat) {
      case 'Chicken':
        return '🍗';
      case 'Veggie':
        return '🥦';
      default:
        return '🥩';
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final width = MediaQuery.of(context).size.width;
    final boxHeight = width < 400 ? 150.0 : 180.0;

    final layers = <String>[
      '🍞',
      if (order.extras.contains('Lettuce')) '🥬',
      if (order.extras.contains('Tomato')) '🍅',
      if (order.extras.contains('Cheese')) '🧀',
      if (order.extras.contains('Bacon')) '🥓',
      if (order.extras.contains('Jalapeños')) '🌶️',
      _meatEmoji,
      '🍞',
    ];

    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: boxHeight,
              width: double.infinity,
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final l in layers)
                        Text(l, style: const TextStyle(fontSize: 26, height: 1.1)),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              '${order.bread} bread • ${order.meat}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Tooltip(
                  message: 'Live price',
                  child: Text('\$${order.totalPrice.toStringAsFixed(2)}',
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold)),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Text('|'),
                ),
                Tooltip(
                  message: 'Total calories',
                  child: Text('🔥 ${order.totalCalories} cal',
                      style: const TextStyle(fontSize: 18)),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Allergens: ${order.allergens.isEmpty ? 'None' : order.allergens.join(', ')}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            if (order.containsPork)
              const Padding(
                padding: EdgeInsets.only(top: 6),
                child: Text('⚠️ Contains Pork',
                    style: TextStyle(
                        color: Colors.red, fontWeight: FontWeight.bold)),
              ),
          ],
        ),
      ),
    );
  }
}
