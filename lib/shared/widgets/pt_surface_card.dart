import 'package:flutter/material.dart';

import '../theme/pt_colors.dart';

/// White panel with rounded corners like program cards in `ProgramList.tsx`.
class PtSurfaceCard extends StatelessWidget {
  const PtSurfaceCard({super.key, required this.child, this.padding = const EdgeInsets.all(16)});

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 16, 12, 24),
      child: Material(
        color: PtColors.white,
        elevation: 2,
        shadowColor: Colors.black26,
        borderRadius: BorderRadius.circular(14),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}
