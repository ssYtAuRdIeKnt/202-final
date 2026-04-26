import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'shared/theme/pt_theme.dart';
import 'data/program_repository.dart';
import 'cubit/program_generation_cubit.dart';
import 'screens/home_dashboard_screen.dart';

class PowerTrackApp extends StatelessWidget {
  const PowerTrackApp({super.key, required this.programRepository});

  final ProgramRepository programRepository;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProgramGenerationCubit(programRepository),
      child: MaterialApp(
        title: 'PowerTrack',
        debugShowCheckedModeBanner: false,
        theme: PtTheme.light(),
        home: const HomeDashboardScreen(),
      ),
    );
  }
}
