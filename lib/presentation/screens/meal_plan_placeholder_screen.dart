import 'package:flutter/material.dart';

class MealPlanPlaceholderScreen extends StatelessWidget {
  const MealPlanPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meal planner'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'AI meal plans',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            Text(
              'This screen will call your meal-plan backend (FastAPI meal-planner-ai or Spring ai-meal-planner) once auth and preferences are wired.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: null,
              child: const Text('Generate weekly plan'),
            ),
            const SizedBox(height: 8),
            Text(
              'Button disabled in alpha — integration path is documented in your course submission notes.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
