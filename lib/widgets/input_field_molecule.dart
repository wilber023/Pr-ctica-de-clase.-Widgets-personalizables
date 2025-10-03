import 'package:flutter/material.dart';

class InputMolecule extends StatelessWidget {
  final String label;
  final String value;
  final Function(String) onChanged;

  const InputMolecule({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        TextField(
          onChanged: onChanged,
          decoration: InputDecoration(
            border: const OutlineInputBorder(),
            hintText: 'Ingresa $label',
          ),
        ),
      ],
    );
  }
}