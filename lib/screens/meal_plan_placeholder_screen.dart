import 'package:flutter/material.dart';

import '../shared/widgets/pt_primary_button.dart';
import '../shared/widgets/pt_section_header.dart';
import '../shared/widgets/pt_shell_scaffold.dart';

class MealPlanPlaceholderScreen extends StatelessWidget {
  const MealPlanPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PtShellScaffold(
      showBack: true,
      headerBelowNav: const PtSectionHeader(title: 'Meal planner'),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text('AI meal plans', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          const Text(
            'This module will be implemented in the future.'
            'My Spring services are not yet ready to be used.',
          ),
          const SizedBox(height: 24),
          PtPrimaryButton(label: 'Generate weekly plan', onPressed: null),
        ],
      ),
    );
  }
}
