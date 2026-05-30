import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomSearchEngine extends ConsumerStatefulWidget {
  TextEditingController control;
  String? hint;
  IconData? suffix;
  Function? changed;
  IconData? preffix;

  CustomSearchEngine({
    super.key,
    required this.control,
    required this.hint,
    required this.changed,
    required this.preffix,
    this.suffix,
  });

  @override
  ConsumerState<CustomSearchEngine> createState() => _CustomSearchEngineState();
}

class _CustomSearchEngineState extends ConsumerState<CustomSearchEngine> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 36),
        child: TextField(
          onChanged: (parameter) {
            widget.changed!(parameter);
          },
          style: GoogleFonts.poppins(
            color: Colors.purple,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          controller: widget.control,
          decoration: InputDecoration(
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
