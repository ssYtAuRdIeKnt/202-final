import 'package:flutter/material.dart';

import '../shared/widgets/pt_labeled_field.dart';

class DashboardBodyMetricFields extends StatelessWidget {
  const DashboardBodyMetricFields({
    super.key,
    required this.age,
    required this.weight,
    required this.height,
  });

  final TextEditingController age;
  final TextEditingController weight;
  final TextEditingController height;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: PtLabeledField(
                label: 'Age',
                field: TextFormField(
                  controller: age,
                  keyboardType: TextInputType.number,
                  validator: (v) {
                    final n = int.tryParse(v ?? '');
                    return (n == null || n < 16 || n > 100) ? '16–100' : null;
                  },
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: PtLabeledField(
                label: 'Weight (kg)',
                field: TextFormField(
                  controller: weight,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  validator: (v) {
                    final n = double.tryParse(v ?? '');
                    return (n == null || n < 30 || n > 300) ? '30–300' : null;
                  },
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        PtLabeledField(
          label: 'Height (cm)',
          field: TextFormField(
            controller: height,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            validator: (v) {
              final n = double.tryParse(v ?? '');
              return (n == null || n < 100 || n > 250) ? '100–250' : null;
            },
          ),
        ),
      ],
    );
  }
}
