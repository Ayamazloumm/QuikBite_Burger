import 'package:flutter/material.dart';
import '../models/burger_order.dart';

class ExtrasSelector extends StatelessWidget {
  final Set<String> selected;
  final void Function(String extra, bool checked) onChanged;

  const ExtrasSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 0),
              child: Text('🧀 Extras',
                  style: Theme.of(context).textTheme.titleMedium),
            ),
            ...BurgerOrder.extraPrices.entries.map((e) {
              return CheckboxListTile(
                dense: true,
                title: Text(e.key),
                subtitle: Text('+\$${e.value.toStringAsFixed(2)}'),
                value: selected.contains(e.key),
                onChanged: (v) => onChanged(e.key, v ?? false),
              );
            }),
          ],
        ),
      ),
    );
  }
}
