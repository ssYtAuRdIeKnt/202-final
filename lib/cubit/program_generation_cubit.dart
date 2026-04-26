import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/gym_cycles_api_client.dart';
import '../data/models/generation_user_payload.dart';
import '../data/program_repository.dart';
import 'program_generation_state.dart';

/// Coordinates async program generation; UI only listens to [ProgramGenerationState].
final class ProgramGenerationCubit extends Cubit<ProgramGenerationState> {
  ProgramGenerationCubit(this._repository) : super(const ProgramGenerationInitial());

  final ProgramRepository _repository;

  Future<void> generate(ProgramCycleKind kind, GenerationUserPayload user) async {
    emit(ProgramGenerationLoading(kind));
    try {
      final weeks = await _repository.generateCycle(kind, user);
      emit(ProgramGenerationSuccess(weeks: weeks, kind: kind));
    } on GymCyclesApiException catch (e) {
      emit(ProgramGenerationFailure('Server error (${e.statusCode}). Check API base URL and CORS for web.'));
    } on Exception catch (e) {
      emit(ProgramGenerationFailure(e.toString()));
    }
  }

  void clearToInitial() {
    emit(const ProgramGenerationInitial());
  }
}
