import 'package:flutter/material.dart';

import '../data/models/activity_level.dart';
import '../shared/widgets/pt_primary_button.dart';
import 'dashboard_body_metric_fields.dart';
import 'dashboard_identity_fields.dart';
import 'dashboard_pr_fields.dart';
import 'dashboard_training_level_menu.dart';

class DashboardFormColumn extends StatelessWidget {
  const DashboardFormColumn({
    super.key,
    required this.name,
    required this.email,
    required this.password,
    required this.age,
    required this.weight,
    required this.height,
    required this.activity,
    required this.onActivity,
    required this.bench,
    required this.squat,
    required this.deadlift,
    required this.loading,
    required this.onGenerate,
    required this.onOpenProgram,
  });

  final TextEditingController name;
  final TextEditingController email;
  final TextEditingController password;
  final TextEditingController age;
  final TextEditingController weight;
  final TextEditingController height;
  final ActivityLevel activity;
  final ValueChanged<ActivityLevel> onActivity;
  final TextEditingController bench;
  final TextEditingController squat;
  final TextEditingController deadlift;
  final bool loading;
  final VoidCallback onGenerate;
  final VoidCallback? onOpenProgram;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DashboardIdentityFields(name: name, email: email, password: password),
        const SizedBox(height: 16),
        DashboardBodyMetricFields(age: age, weight: weight, height: height),
        const SizedBox(height: 16),
        DashboardTrainingLevelMenu(value: activity, onChanged: onActivity, enabled: !loading),
        const SizedBox(height: 16),
        DashboardPrFields(bench: bench, squat: squat, deadlift: deadlift),
        const SizedBox(height: 20),
        PtPrimaryButton(
          label: 'Generate program',
          busyLabel: 'Generating…',
          onPressed: loading ? null : onGenerate,
        ),
        if (onOpenProgram != null) ...[
          const SizedBox(height: 10),
          OutlinedButton(onPressed: onOpenProgram, child: const Text('View last program')),
        ],
      ],
    );
  }
}
