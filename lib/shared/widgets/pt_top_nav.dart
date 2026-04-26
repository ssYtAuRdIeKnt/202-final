import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/pt_colors.dart';

/// Top bar inspired by `gym-cycles-back/frontend/src/components/Navbar.tsx`.
class PtTopNav extends StatelessWidget implements PreferredSizeWidget {
  const PtTopNav({
    super.key,
    this.showBack = false,
    this.onBack,
    this.onMeals,
  });

  final bool showBack;
  final VoidCallback? onBack;
  final VoidCallback? onMeals;

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: PtColors.white,
      child: Container(
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: PtColors.navLine)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        height: 56,
        child: Row(
          children: [
            if (showBack)
              IconButton(
                icon: const Icon(Icons.arrow_back, color: PtColors.brown),
                onPressed: onBack ?? () => Navigator.maybePop(context),
              ),
            Text(
              'PowerTrack',
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: PtColors.brownAccent,
              ),
            ),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.search, color: PtColors.brown),
              onPressed: () {},
            ),
            if (onMeals != null)
              IconButton(
                icon: const Icon(Icons.restaurant_menu_outlined, color: PtColors.brown),
                onPressed: onMeals,
              ),
            TextButton(
              onPressed: () {},
              child: Text('Login', style: TextStyle(color: PtColors.brown, fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
