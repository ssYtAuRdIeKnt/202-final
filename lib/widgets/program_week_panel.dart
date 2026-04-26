import 'dart:convert';

import 'package:flutter/material.dart';

import '../data/models/training_week.dart';
import '../shared/theme/pt_colors.dart';
import '../shared/widgets/pt_surface_card.dart';

class ProgramWeekPanel extends StatelessWidget {
  const ProgramWeekPanel({super.key, required this.week});

  final TrainingWeek week;

  static String _body(List<dynamic> items) {
    try {
      return const JsonEncoder.withIndent('  ').convert(items);
    } on Object {
      return items.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PtSurfaceCard(
      padding: EdgeInsets.zero,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          title: Text('Week ${week.weekNumber}', style: const TextStyle(fontWeight: FontWeight.w600)),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: SelectableText(
                _body(week.weekStructure),
                style: const TextStyle(fontSize: 12, height: 1.35, color: PtColors.muted, fontFamily: 'monospace'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
