import 'package:equatable/equatable.dart';

import '../../data/gym_cycles_api_client.dart';
import '../../data/models/training_week.dart';

sealed class ProgramGenerationState extends Equatable {
  const ProgramGenerationState();

  @override
  List<Object?> get props => [];
}

final class ProgramGenerationInitial extends ProgramGenerationState {
  const ProgramGenerationInitial();
}

final class ProgramGenerationLoading extends ProgramGenerationState {
  const ProgramGenerationLoading(this.kind);

  final ProgramCycleKind kind;

  @override
  List<Object?> get props => [kind];
}

final class ProgramGenerationSuccess extends ProgramGenerationState {
  const ProgramGenerationSuccess({
    required this.weeks,
    required this.kind,
  });

  final List<TrainingWeek> weeks;
  final ProgramCycleKind kind;

  @override
  List<Object?> get props => [weeks, kind];
}

final class ProgramGenerationFailure extends ProgramGenerationState {
  const ProgramGenerationFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
