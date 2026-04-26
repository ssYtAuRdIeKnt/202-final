import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/gym_cycles_api_client.dart';
import '../shared/theme/pt_colors.dart';

/// Copy aligned with `StrengthProgramDetails.tsx` / `HypertrophyProgramDetails.tsx` in GymCycles.
class DashboardIntroBlock extends StatelessWidget {
  const DashboardIntroBlock({super.key, required this.kind});

  final ProgramCycleKind kind;

  static const _conditions = [
    'If the athlete has any injury in the acute phase, then it is not recommended to start the cycle.',
    'The cycle includes three workouts within a weekly microcycle. On other days the athlete may perform a light warm-up or flexibility exercises. Intensive physical exercises on rest days are not recommended.',
    'Enter your data to receive a personalized program.',
  ];

  @override
  Widget build(BuildContext context) {
    final title = kind == ProgramCycleKind.strength ? 'Power cycle' : 'Hypertrophy cycle';
    final body = kind == ProgramCycleKind.strength ? _strengthBody : _hypertrophyBody;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: GoogleFonts.poppins(fontSize: 26, fontWeight: FontWeight.w600)),
        const SizedBox(height: 16),
        Text(body, style: const TextStyle(fontSize: 16, height: 1.55)),
        const SizedBox(height: 14),
        Text(
          'Conditions for performing the cycle:',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: PtColors.brownAccent, fontSize: 16),
        ),
        const SizedBox(height: 8),
        ..._conditions.map((t) => _Bullet(t)),
      ],
    );
  }
}

const _strengthBody =
    'Strength cycle for a powerlifter that is suitable for athletes at the II-KMS level, since it was tested on athletes of that level and has proven to be effective. The program uses linear periodization with a gradual increase in training intensity. The cycle is designed for people who have a high level of exercise execution, so some adjustments are permitted during the implementation of this mesocycle. The athlete must have good flexibility, correct joint angles, and overall technique must necessarily be at a high level.';

const _hypertrophyBody =
    'This hypertrophy cycle is designed for intermediate-level athletes who aim to effectively increase muscle cross-sectional area. The program is oriented toward athletes with 1-3 years of gym experience, provided they follow a regimen, proper load dosing, and nutrition, and are motivated to increase muscle mass. The cycle is built using wave periodization and a "full-body" system. Preference is given to compound exercises, but there are also isolation exercises designed to add load to individual muscle groups.';

class _Bullet extends StatelessWidget {
  const _Bullet(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(color: PtColors.brownAccent, fontSize: 16)),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 15, height: 1.45))),
        ],
      ),
    );
  }
}
