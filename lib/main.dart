import 'package:flutter/widgets.dart';

import 'app.dart';
import 'data/gym_cycles_api_client.dart';
import 'data/program_repository.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final apiClient = GymCyclesApiClient();
  final repository = RemoteProgramRepository(apiClient);
  runApp(PowerTrackApp(programRepository: repository));
}
