import 'package:flutter/material.dart';

import '../data/models/activity_level.dart';
import '../shared/theme/pt_colors.dart';
import '../shared/widgets/pt_labeled_field.dart';

/// Same three options as the React `<select>` (Beginner / Intermediate / Advanced).
class DashboardTrainingLevelMenu extends StatelessWidget {
  const DashboardTrainingLevelMenu({
    super.key,
    required this.value,
    required this.onChanged,
    required this.enabled,
  });

  final ActivityLevel value;
  final ValueChanged<ActivityLevel> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return PtLabeledField(
      label: 'Training level',
      field: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: ActivityLevel.values.map((level) {
          final label = '${level.name[0].toUpperCase()}${level.name.substring(1)}';
          return ChoiceChip(
            label: Text(label),
            selected: value == level,
            selectedColor: PtColors.highlight,
            labelStyle: TextStyle(color: value == level ? PtColors.brownAccent : PtColors.navInactive),
            side: const BorderSide(color: Color(0xFFCCCCCC)),
            onSelected: enabled
                ? (sel) {
                    if (sel) {
                      onChanged(level);
                    }
                  }
                : null,
          );
        }).toList(),
      ),
    );
  }
}
