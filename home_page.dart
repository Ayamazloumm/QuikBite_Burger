import 'package:flutter/material.dart';
import '../models/burger_order.dart';
import '../widgets/preview_card.dart';
import '../widgets/chip_selector.dart';
import '../widgets/extras_selector.dart';
import '../widgets/total_bar.dart';
import 'order_page.dart';

class HomePage extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const HomePage({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final BurgerOrder _order = BurgerOrder();
  int _orderCount = 0; // cart counter

  Future<void> _placeOrder() async {
    // open the order page and wait for its result (true = confirmed)
    final confirmed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (context) => OrderPage(order: _order)),
    );

    if (confirmed == true && mounted) {
      setState(() {
        _orderCount++;
        _order.reset();
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('✅ Order placed successfully!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    final maxContentWidth = isLandscape ? screenWidth * 0.7 : 700.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('🍔 QuickBite'),
        centerTitle: true,
        actions: [
          Tooltip(
            message: 'Surprise Me!',
            child: IconButton(
              icon: const Icon(Icons.casino),
              onPressed: () => setState(() => _order.randomize()),
            ),
          ),
          Tooltip(
            message: widget.isDark ? 'Light mode' : 'Dark mode',
            child: IconButton(
              icon: Icon(widget.isDark ? Icons.light_mode : Icons.dark_mode),
              onPressed: widget.onToggleTheme,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12, left: 4),
            child: Tooltip(
              message: 'Orders placed',
              child: Badge(
                label: Text('$_orderCount'),
                isLabelVisible: _orderCount > 0,
                child: const Icon(Icons.shopping_cart_outlined),
              ),
            ),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxContentWidth),
          child: ListView(
            padding: const EdgeInsets.all(12),
            children: [
              PreviewCard(order: _order),
              const SizedBox(height: 8),
              ChipSelector(
                title: '🥖 Choose bread',
                options: BurgerOrder.breadPrices,
                selected: _order.bread,
                onSelected: (v) => setState(() => _order.bread = v),
              ),
              const SizedBox(height: 8),
              ChipSelector(
                title: '🥩 Choose meat',
                options: BurgerOrder.meatPrices,
                selected: _order.meat,
                onSelected: (v) => setState(() => _order.meat = v),
              ),
              const SizedBox(height: 8),
              ExtrasSelector(
                selected: _order.extras,
                onChanged: (extra, checked) => setState(() {
                  if (checked) {
                    _order.extras.add(extra);
                  } else {
                    _order.extras.remove(extra);
                  }
                }),
              ),
              const SizedBox(height: 8),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('🌶️ Spice level: ${_order.spiceLabel}',
                          style: Theme.of(context).textTheme.titleMedium),
                      Slider(
                        value: _order.spiceLevel.toDouble(),
                        min: 0,
                        max: 5,
                        divisions: 5,
                        label: _order.spiceLabel,
                        onChanged: (v) =>
                            setState(() => _order.spiceLevel = v.round()),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('🥤 Choose drink',
                          style: Theme.of(context).textTheme.titleMedium),
                      DropdownButton<String>(
                        isExpanded: true,
                        value: _order.drink,
                        items: BurgerOrder.drinkPrices.entries.map((e) {
                          final p = e.value > 0
                              ? ' (+\$${e.value.toStringAsFixed(2)})'
                              : '';
                          return DropdownMenuItem(
                            value: e.key,
                            child: Text('${e.key}$p'),
                          );
                        }).toList(),
                        onChanged: (v) {
                          if (v != null) setState(() => _order.drink = v);
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
      bottomNavigationBar: TotalBar(order: _order, onPlaceOrder: _placeOrder),
    );
  }
}
