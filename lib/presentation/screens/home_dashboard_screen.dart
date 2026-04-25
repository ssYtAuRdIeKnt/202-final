import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/gym_cycles_api_client.dart';
import '../../data/models/activity_level.dart';
import '../../data/models/generation_user_payload.dart';
import '../cubit/program_generation_cubit.dart';
import '../cubit/program_generation_state.dart';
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

  GenerationUserPayload? _readPayload() {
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

  Future<void> _runGeneration() async {
    final payload = _readPayload();
    if (payload == null) {
      return;
    }
    FocusScope.of(context).unfocus();
    await context.read<ProgramGenerationCubit>().generate(_selectedKind, payload);
  }

  void _openProgramIfSuccess(ProgramGenerationState state) {
    if (state is ProgramGenerationSuccess) {
      Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => const ProgramOverviewScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PowerTrack'),
        actions: [
          IconButton(
            tooltip: 'Meal planner (preview)',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const MealPlanPlaceholderScreen()),
              );
            },
            icon: const Icon(Icons.restaurant_menu_outlined),
          ),
        ],
      ),
      body: BlocConsumer<ProgramGenerationCubit, ProgramGenerationState>(
        listener: (context, state) {
          if (state is ProgramGenerationFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
          if (state is ProgramGenerationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Program loaded. Opening overview…')),
            );
            _openProgramIfSuccess(state);
          }
        },
        builder: (context, state) {
          final loading = state is ProgramGenerationLoading;
          return AbsorbPointer(
            absorbing: loading,
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text(
                  'Dashboard',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 4),
                Text(
                  'Generate a mesocycle from your GymCycles backend. Adjust numbers to match your profile.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 20),
                if (loading)
                  const Padding(
                    padding: EdgeInsets.only(bottom: 16),
                    child: LinearProgressIndicator(),
                  ),
                Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text('Profile (sent to /api/.../cycle)', style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _name,
                        decoration: const InputDecoration(labelText: 'Display name'),
                        textInputAction: TextInputAction.next,
                        validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _email,
                        decoration: const InputDecoration(labelText: 'Email'),
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        validator: (v) => (v == null || !v.contains('@')) ? 'Valid email required' : null,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _password,
                        decoration: const InputDecoration(labelText: 'Password (min 6)'),
                        obscureText: true,
                        textInputAction: TextInputAction.next,
                        validator: (v) => (v == null || v.length < 6) ? 'At least 6 characters' : null,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _age,
                              decoration: const InputDecoration(labelText: 'Age'),
                              keyboardType: TextInputType.number,
                              validator: (v) {
                                final n = int.tryParse(v ?? '');
                                if (n == null || n < 16 || n > 100) {
                                  return '16–100';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextFormField(
                              controller: _weight,
                              decoration: const InputDecoration(labelText: 'Weight (kg)'),
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              validator: (v) {
                                final n = double.tryParse(v ?? '');
                                if (n == null || n < 30 || n > 300) {
                                  return '30–300';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _height,
                        decoration: const InputDecoration(labelText: 'Height (cm)'),
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        validator: (v) {
                          final n = double.tryParse(v ?? '');
                          if (n == null || n < 100 || n > 250) {
                            return '100–250';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      Text('Training experience', style: Theme.of(context).textTheme.titleSmall),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: ActivityLevel.values.map((level) {
                          final label = '${level.name[0].toUpperCase()}${level.name.substring(1)}';
                          return ChoiceChip(
                            label: Text(label),
                            selected: _activity == level,
                            onSelected: loading
                                ? null
                                : (selected) {
                                    if (selected) {
                                      setState(() => _activity = level);
                                    }
                                  },
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 16),
                      Text('Competition PRs (kg)', style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _squat,
                              decoration: const InputDecoration(labelText: 'Squat'),
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              validator: (v) => double.tryParse(v ?? '') == null ? 'Number' : null,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextFormField(
                              controller: _bench,
                              decoration: const InputDecoration(labelText: 'Bench'),
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              validator: (v) => double.tryParse(v ?? '') == null ? 'Number' : null,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextFormField(
                              controller: _deadlift,
                              decoration: const InputDecoration(labelText: 'Deadlift'),
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              validator: (v) => double.tryParse(v ?? '') == null ? 'Number' : null,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      SegmentedButton<ProgramCycleKind>(
                        segments: const [
                          ButtonSegment(
                            value: ProgramCycleKind.strength,
                            label: Text('Strength'),
                            icon: Icon(Icons.fitness_center),
                          ),
                          ButtonSegment(
                            value: ProgramCycleKind.hypertrophy,
                            label: Text('Hypertrophy'),
                            icon: Icon(Icons.show_chart),
                          ),
                        ],
                        selected: {_selectedKind},
                        onSelectionChanged: (s) {
                          if (loading) {
                            return;
                          }
                          setState(() => _selectedKind = s.first);
                        },
                      ),
                      const SizedBox(height: 16),
                      FilledButton.icon(
                        onPressed: loading ? null : _runGeneration,
                        icon: const Icon(Icons.auto_awesome_motion),
                        label: const Text('Build program from API'),
                      ),
                      if (state is ProgramGenerationSuccess) ...[
                        const SizedBox(height: 8),
                        OutlinedButton.icon(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(builder: (_) => const ProgramOverviewScreen()),
                            );
                          },
                          icon: const Icon(Icons.list_alt),
                          label: const Text('View last program'),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                Text('Coming in later milestones', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                _disabledTile(context, Icons.play_circle_outline, 'Start workout session', 'Logging sets and RPE'),
                _disabledTile(context, Icons.insights, 'Progress analytics', 'Trends for SBD and volume'),
                _disabledTile(context, Icons.person_outline, 'Account & sync', 'Auth against /api/users'),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _disabledTile(BuildContext context, IconData icon, String title, String subtitle) {
    return Opacity(
      opacity: 0.45,
      child: Card(
        margin: const EdgeInsets.only(bottom: 8),
        child: ListTile(
          leading: Icon(icon),
          title: Text(title),
          subtitle: Text(subtitle),
          trailing: const Icon(Icons.lock_clock),
        ),
      ),
    );
  }
}
