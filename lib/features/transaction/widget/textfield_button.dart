import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

// ignore: must_be_immutable
class TextfieldButton extends ConsumerStatefulWidget {
  TextEditingController control;
  String? hint;
  IconData? suffix;
  Function? tap;
  bool? readStatus;
  String? errorMessage;
  TextfieldButton({
    super.key,
    required this.control,
    required this.hint,
    required this.suffix,
    required this.tap,
    required this.readStatus,
    required this.errorMessage,
  });

  @override
  ConsumerState<TextfieldButton> createState() => _TextfieldButtonState();
}

class _TextfieldButtonState extends ConsumerState<TextfieldButton> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 36),
        child: TextField(
          onTap: () async {
            widget.tap!();
          },
          style: GoogleFonts.poppins(
            color: Colors.purple,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          controller: widget.control,
          readOnly: widget.readStatus!,
          decoration: InputDecoration(
            errorText: widget.errorMessage,
            hintStyle: GoogleFonts.poppins(color: Colors.grey, fontSize: 16),
            filled: true,
            fillColor: Color.fromARGB(255, 230, 229, 229),
            contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            hintText: widget.hint,
            
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color: Colors.grey),
            ),
            suffixIcon: Icon(widget.suffix, color: Colors.purple),
          ),
        ),
      ),
    );
  }
}
