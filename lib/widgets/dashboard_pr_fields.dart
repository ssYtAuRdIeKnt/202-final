import 'package:flutter/material.dart';

import '../shared/widgets/pt_labeled_field.dart';

class DashboardPrFields extends StatelessWidget {
  const DashboardPrFields({
    super.key,
    required this.bench,
    required this.squat,
    required this.deadlift,
  });

  final TextEditingController bench;
  final TextEditingController squat;
  final TextEditingController deadlift;

  @override
  Widget build(BuildContext context) {
    String? num(String? v) => double.tryParse(v ?? '') == null ? 'Number' : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PtLabeledField(
          label: 'Your bench press PR (kg)',
          field: TextFormField(controller: bench, keyboardType: const TextInputType.numberWithOptions(decimal: true), validator: num),
        ),
        const SizedBox(height: 12),
        PtLabeledField(
          label: 'Your squat PR (kg)',
          field: TextFormField(controller: squat, keyboardType: const TextInputType.numberWithOptions(decimal: true), validator: num),
        ),
        const SizedBox(height: 12),
        PtLabeledField(
          label: 'Your deadlift PR (kg)',
          field: TextFormField(controller: deadlift, keyboardType: const TextInputType.numberWithOptions(decimal: true), validator: num),
        ),
      ],
    );
  }
}
