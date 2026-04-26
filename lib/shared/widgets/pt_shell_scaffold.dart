import 'package:flutter/material.dart';

import '../theme/pt_colors.dart';
import 'pt_top_nav.dart';

/// Shared chrome: top nav + [headerBelowNav] (tabs or section title) + scroll region.
class PtShellScaffold extends StatelessWidget {
  const PtShellScaffold({
    super.key,
    required this.headerBelowNav,
    required this.body,
    this.showBack = false,
    this.onBack,
    this.onMeals,
  });

  final Widget headerBelowNav;
  final Widget body;
  final bool showBack;
  final VoidCallback? onBack;
  final VoidCallback? onMeals;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PtColors.frame,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PtTopNav(showBack: showBack, onBack: onBack, onMeals: onMeals),
            headerBelowNav,
            Expanded(
              child: Container(
                color: PtColors.page,
                child: body,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
