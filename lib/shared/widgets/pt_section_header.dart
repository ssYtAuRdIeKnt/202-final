import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/pt_colors.dart';

/// Grey strip + brown vertical bar, similar to the mobile “Program list” row.
class PtSectionHeader extends StatelessWidget {
  const PtSectionHeader({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFE8E8E8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
          Container(width: 4, height: 26, color: PtColors.brownAccent),
          const SizedBox(width: 10),
          Text(
            title,
            style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
