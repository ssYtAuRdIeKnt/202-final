import 'package:flutter/material.dart';

/// Single form row matching `StrengthProgramDetails` label + bordered input.
class PtLabeledField extends StatelessWidget {
  const PtLabeledField({
    super.key,
    required this.label,
    required this.field,
  });

  final String label;
  final Widget field;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
        const SizedBox(height: 6),
        field,
      ],
    );
  }
}
