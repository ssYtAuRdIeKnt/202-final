import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/program_generation_cubit.dart';
import '../cubit/program_generation_state.dart';
import '../data/gym_cycles_api_client.dart';
import '../data/models/activity_level.dart';
import '../data/models/generation_user_payload.dart';
import '../shared/widgets/pt_cycle_sticky_bar.dart';
import '../shared/widgets/pt_shell_scaffold.dart';
import '../shared/widgets/pt_surface_card.dart';
import '../widgets/dashboard_form_column.dart';
import '../widgets/dashboard_intro_block.dart';
import 'meal_plan_placeholder_screen.dart';
import 'program_overview_screen.dart';

class HomeDashboardScreen extends StatefulWidget {
  const HomeDashboardScreen({super.key});

  @override
  State<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController(text: 'PowerTrack User');
  final _email = TextEditingController(text: 'demo@powertrack.local');
  final _password = TextEditingController(text: 'demo12');
  final _age = TextEditingController(text: '24');
  final _weight = TextEditingController(text: '82');
  final _height = TextEditingController(text: '178');
  final _bench = TextEditingController(text: '100');
  final _squat = TextEditingController(text: '140');
  final _deadlift = TextEditingController(text: '180');
  ActivityLevel _activity = ActivityLevel.intermediate;
  ProgramCycleKind _selectedKind = ProgramCycleKind.strength;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _age.dispose();
    _weight.dispose();
    _height.dispose();
    _bench.dispose();
    _squat.dispose();
    _deadlift.dispose();
    super.dispose();
  }

  GenerationUserPayload? _payload() {
    if (!_formKey.currentState!.validate()) {
      return null;
    }
    return GenerationUserPayload(
      name: _name.text.trim(),
      email: _email.text.trim(),
      password: _password.text,
      age: int.parse(_age.text.trim()),
      weight: double.parse(_weight.text.trim()),
      height: double.parse(_height.text.trim()),
      activityLevel: _activity,
      benchPr: double.parse(_bench.text.trim()),
      squatPr: double.parse(_squat.text.trim()),
      deadliftPr: double.parse(_deadlift.text.trim()),
    );
  }

  Future<void> _generate(BuildContext context) async {
    final p = _payload();
    if (p == null) {
      return;
    }
    FocusScope.of(context).unfocus();
    await context.read<ProgramGenerationCubit>().generate(_selectedKind, p);
  }

  void _openProgram(BuildContext context) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const ProgramOverviewScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return PtShellScaffold(
      headerBelowNav: PtCycleStickyBar(
        selected: _selectedKind,
        onChanged: (k) => setState(() => _selectedKind = k),
        enabled: context.watch<ProgramGenerationCubit>().state is! ProgramGenerationLoading,
      ),
      onMeals: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const MealPlanPlaceholderScreen())),
      body: BlocConsumer<ProgramGenerationCubit, ProgramGenerationState>(
        listener: (context, state) {
          if (state is ProgramGenerationFailure) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
          }
          if (state is ProgramGenerationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Program ready.')));
            _openProgram(context);
          }
        },
        builder: (context, state) {
          final loading = state is ProgramGenerationLoading;
          return AbsorbPointer(
            absorbing: loading,
            child: ListView(
              children: [
                if (loading) const LinearProgressIndicator(minHeight: 3),
                PtSurfaceCard(
                  child: Form(
                    key: _formKey,
                    child: LayoutBuilder(
                      builder: (context, c) {
                        final wide = c.maxWidth >= 720;
                        final intro = DashboardIntroBlock(kind: _selectedKind);
                        final form = DashboardFormColumn(
                          name: _name,
                          email: _email,
                          password: _password,
                          age: _age,
                          weight: _weight,
                          height: _height,
                          activity: _activity,
                          onActivity: (v) => setState(() => _activity = v),
                          bench: _bench,
                          squat: _squat,
                          deadlift: _deadlift,
                          loading: loading,
                          onGenerate: () => _generate(context),
                          onOpenProgram: state is ProgramGenerationSuccess ? () => _openProgram(context) : null,
                        );
                        if (wide) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(flex: 5, child: intro),
                              const SizedBox(width: 24),
                              Expanded(flex: 4, child: form),
                            ],
                          );
                        }
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            intro,
                            const SizedBox(height: 20),
                            form,
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
