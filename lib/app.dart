import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/theme/app_theme.dart';
import 'data/program_repository.dart';
import 'presentation/cubit/program_generation_cubit.dart';
import 'presentation/screens/home_dashboard_screen.dart';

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
        theme: AppTheme.dark(),
        home: const HomeDashboardScreen(),
      ),
    );
  }
}
