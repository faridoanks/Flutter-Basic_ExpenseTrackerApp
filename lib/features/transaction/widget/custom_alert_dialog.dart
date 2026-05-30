import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

// ignore: must_be_immutable
class CustomAlertDialog extends ConsumerStatefulWidget {
  final String? title;
  final Function? onFirstConfirm;
  Function? onSecondConfirm;
  String? content;
  CustomAlertDialog({
    super.key,
    required this.title,
    required this.onFirstConfirm,
    this.onSecondConfirm,
    this.content,
  });

  @override
  ConsumerState<CustomAlertDialog> createState() => _CustomAlertDialogState();
}

class _CustomAlertDialogState extends ConsumerState<CustomAlertDialog> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Column(
        children: [
          const Icon(Icons.check_circle, color: Colors.purple, size: 48),
          const SizedBox(height: 8),
          Text(widget.title!,
            style: GoogleFonts.poppins(
              color: Colors.purple,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      titleTextStyle: GoogleFonts.poppins(
        color: Colors.purple,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
      content: widget.content == null
          ? null
          : Text(
              widget.content!,
              style: GoogleFonts.poppins(color: Colors.black, fontSize: 12),
            ),
      actions: [
        TextButton(
          style: TextButton.styleFrom(backgroundColor: Colors.purple),
          onPressed: () {
            widget.onFirstConfirm!();
          },
          child: Text(
            "Confirm",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        if (widget.onSecondConfirm != null)
          TextButton(
            style: TextButton.styleFrom(backgroundColor: Colors.purple),
            onPressed: () {
              widget.onSecondConfirm!();
            },
            child: Text(
              "Cancel",
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
      ],
    );
  }
}
