import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ContactMeField extends StatefulWidget {
  final TextEditingController? controller;
  final bool error;
  final double width;
  final double height;
  final String hintText;
  final int maxLine;

  ContactMeField({
    this.controller,
    this.error = false,
    this.width = double.maxFinite,
    this.height = 100,
    this.hintText = '',
    this.maxLine = 1,
  });

  @override
  _ContactMeFieldState createState() => _ContactMeFieldState();
}

class _ContactMeFieldState extends State<ContactMeField> {
  bool hover = false;
  FocusNode focus = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: Colors.transparent,
      ),
      child: InkWell(
        onTap: () {
          focus.requestFocus();
        },
        onHover: (hov) {
          setState(() {
            hover = hov;
          });
        },
        child: AnimatedContainer(
          duration: Duration(milliseconds: 250),
          decoration: BoxDecoration(
            color: widget.error
                ? Colors.red.withValues(alpha: 0.1)
                : hover
                    ? Colors.black.withValues(alpha: 0.1)
                    : Colors.transparent,
            border: Border.all(
                color: widget.error ? Colors.red : Colors.black, width: 2.0),
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 8.0, top: 4),
            child: TextField(
              focusNode: focus,
              maxLines: widget.maxLine,
              controller: widget.controller,
              style: GoogleFonts.cairo(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.bold),
              decoration: InputDecoration.collapsed(
                hintText: widget.hintText,
                hintStyle: GoogleFonts.cairo(
                    fontSize: 16,
                    color: widget.error ? Colors.red : Colors.black,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
