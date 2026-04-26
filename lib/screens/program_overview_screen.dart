import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/program_generation_cubit.dart';
import '../cubit/program_generation_state.dart';
import '../data/gym_cycles_api_client.dart';
import '../shared/widgets/pt_section_header.dart';
import '../shared/widgets/pt_shell_scaffold.dart';
import '../widgets/program_week_panel.dart';

class ProgramOverviewScreen extends StatelessWidget {
  const ProgramOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PtShellScaffold(
      showBack: true,
      headerBelowNav: const PtSectionHeader(title: 'Program overview'),
      body: BlocBuilder<ProgramGenerationCubit, ProgramGenerationState>(
        builder: (context, state) {
          if (state is ProgramGenerationSuccess) {
            final title = state.kind == ProgramCycleKind.strength ? 'Strength mesocycle' : 'Hypertrophy mesocycle';
            return ListView(
              padding: const EdgeInsets.only(top: 8, bottom: 24),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(title, style: Theme.of(context).textTheme.titleLarge),
                ),
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text('${state.weeks.length} weeks', style: Theme.of(context).textTheme.bodyMedium),
                ),
                const SizedBox(height: 8),
                ...state.weeks.map((w) => ProgramWeekPanel(week: w)),
              ],
            );
          }
          if (state is ProgramGenerationLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text('Generate a program from the dashboard first.', textAlign: TextAlign.center),
            ),
          );
        },
      ),
    );
  }
}
