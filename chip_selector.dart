import 'package:flutter/material.dart';

/// Reusable "title + ChoiceChips" section (used for bread and meat).
class ChipSelector extends StatelessWidget {
  final String title;
  final Map<String, double> options; // name -> extra price
  final String selected;
  final ValueChanged<String> onSelected;

  const ChipSelector({
    super.key,
    required this.title,
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: options.entries.map((e) {
                final price =
                    e.value > 0 ? ' (+\$${e.value.toStringAsFixed(2)})' : '';
                return ChoiceChip(
                  label: Text('${e.key}$price'),
                  selected: selected == e.key,
                  onSelected: (_) => onSelected(e.key),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
