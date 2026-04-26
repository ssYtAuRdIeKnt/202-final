import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../data/gym_cycles_api_client.dart';
import '../theme/pt_colors.dart';

/// Sticky cycle switch (replaces the old “Program builder” strip on the home screen).
class PtCycleStickyBar extends StatelessWidget {
  const PtCycleStickyBar({
    super.key,
    required this.selected,
    required this.onChanged,
    required this.enabled,
  });

  final ProgramCycleKind selected;
  final ValueChanged<ProgramCycleKind> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFE8E8E8),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
        child: Row(
          children: [
            Expanded(child: _cell(ProgramCycleKind.strength, 'Strength')),
            const SizedBox(width: 10),
            Expanded(child: _cell(ProgramCycleKind.hypertrophy, 'Hypertrophy')),
          ],
        ),
      ),
    );
  }

  Widget _cell(ProgramCycleKind kind, String label) {
    final on = selected == kind;
    return Material(
      color: on ? PtColors.button : PtColors.white,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: enabled ? () => onChanged(kind) : null,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Center(
            child: Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: on ? Colors.white : PtColors.brown,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
