import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomElevatedButton extends ConsumerStatefulWidget {
  final Function? pressed;
  final String? textInButton;

  CustomElevatedButton({
    super.key,
    required this.pressed,
    required this.textInButton,
  });

  @override
  ConsumerState<CustomElevatedButton> createState() =>
      _CustomElevatedButtonState();
}

class _CustomElevatedButtonState extends ConsumerState<CustomElevatedButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        widget.pressed!();
      },
      child: Text(
        widget.textInButton!,
        style: GoogleFonts.poppins(fontSize: 16, color: Colors.white),
      ),
      style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
    );
  }
}
