import 'package:flutter_test/flutter_test.dart';

import 'package:powertrack/app.dart';
import 'package:powertrack/data/gym_cycles_api_client.dart';
import 'package:powertrack/data/models/generation_user_payload.dart';
import 'package:powertrack/data/models/training_week.dart';
import 'package:powertrack/data/program_repository.dart';

class _FakeProgramRepository implements ProgramRepository {
  @override
  Future<List<TrainingWeek>> generateCycle(
    ProgramCycleKind kind,
    GenerationUserPayload user,
  ) async {
    return [
      TrainingWeek(
        weekNumber: 1,
        weekStructure: [
          {'day': 'Monday', 'focus': 'Squat volume'},
        ],
      ),
    ];
  }
}

void main() {
  testWidgets('dashboard shows PowerTrack title', (WidgetTester tester) async {
    await tester.pumpWidget(
      PowerTrackApp(programRepository: _FakeProgramRepository()),
    );

    expect(find.text('PowerTrack'), findsOneWidget);
    expect(find.textContaining('GymCycles'), findsWidgets);
  });
}
