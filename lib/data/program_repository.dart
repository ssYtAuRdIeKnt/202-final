import 'gym_cycles_api_client.dart';
import 'models/generation_user_payload.dart';
import 'models/training_week.dart';

/// Abstraction so the UI (Cubit) never imports `http` directly.
///
/// For the lecturer: this is the “integration boundary” you swap when
/// switching between remote API, mocks in tests, or a future local cache.
abstract interface class ProgramRepository {
  Future<List<TrainingWeek>> generateCycle(ProgramCycleKind kind, GenerationUserPayload user);
}

/// Live implementation backed by [GymCyclesApiClient].
final class RemoteProgramRepository implements ProgramRepository {
  RemoteProgramRepository(this._client);

  final GymCyclesApiClient _client;

  @override
  Future<List<TrainingWeek>> generateCycle(
    ProgramCycleKind kind,
    GenerationUserPayload user,
  ) {
    return _client.generateCycle(kind, user);
  }
}
