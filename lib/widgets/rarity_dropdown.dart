import 'package:flutter/material.dart';
import '../models/cat.dart';

class RarityDropdown extends StatelessWidget {
  final Rarity? value;
  final ValueChanged<Rarity?> onChanged;

  const RarityDropdown({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<Rarity>(
      initialValue: value,
      decoration: const InputDecoration(
        labelText: 'Rarity',
        border: OutlineInputBorder(),
      ),
      items: Rarity.values
          .map((r) => DropdownMenuItem(value: r, child: Text(r.label)))
          .toList(),
      onChanged: onChanged,
      validator: (v) => v == null ? 'Select a rarity' : null,
    );
  }
}
