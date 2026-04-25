import 'gym_cycles_api_client.dart';
import 'models/generation_user_payload.dart';
import 'models/training_week.dart';

abstract interface class ProgramRepository {
  Future<List<TrainingWeek>> generateCycle(ProgramCycleKind kind, GenerationUserPayload user);
}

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
