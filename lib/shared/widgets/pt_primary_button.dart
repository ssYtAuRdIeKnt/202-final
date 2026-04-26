import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/pt_colors.dart';

/// Primary CTA colour `#7B4B3A` from the React “Generate program” button.
class PtPrimaryButton extends StatelessWidget {
  const PtPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.busyLabel,
  });

  final String label;
  final VoidCallback? onPressed;
  final String? busyLabel;

  @override
  Widget build(BuildContext context) {
    final busy = onPressed == null;
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: PtColors.button,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onPressed: onPressed,
        child: Text(
          busy ? (busyLabel ?? label) : label,
          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
