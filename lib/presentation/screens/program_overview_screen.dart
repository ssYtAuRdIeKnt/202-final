import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/gym_cycles_api_client.dart';
import '../cubit/program_generation_cubit.dart';
import '../cubit/program_generation_state.dart';

class ProgramOverviewScreen extends StatelessWidget {
  const ProgramOverviewScreen({super.key});

  static String _formatBlock(List<dynamic> items) {
    try {
      return const JsonEncoder.withIndent('  ').convert(items);
    } on Object {
      return items.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Program overview'),
      ),
      body: BlocBuilder<ProgramGenerationCubit, ProgramGenerationState>(
        builder: (context, state) {
          if (state is ProgramGenerationSuccess) {
            final label = state.kind == ProgramCycleKind.strength
                ? 'Strength mesocycle'
                : 'Hypertrophy mesocycle';
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  '${state.weeks.length} weeks from GymCycles API',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                ...state.weeks.map(
                  (w) => Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ExpansionTile(
                      title: Text('Week ${w.weekNumber}'),
                      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      children: [
                        SelectableText(
                          _formatBlock(w.weekStructure),
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                fontFamily: 'monospace',
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }
          if (state is ProgramGenerationLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                'No program loaded yet. Build one from the dashboard.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
          );
        },
      ),
    );
  }
}
