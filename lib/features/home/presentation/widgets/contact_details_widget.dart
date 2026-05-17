import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ContactDetailsWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var scWidth = MediaQuery.of(context).size.width;
    return scWidth >= 415
        ? Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SelectableText(
                'Contact Me :',
                style: GoogleFonts.cairo(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
                textScaler: TextScaler.noScaling,
              ),
              SelectableText(
                'Tel: +963964346124 - Email: info@mysite.com',
                style: GoogleFonts.cairo(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
                textScaler: TextScaler.noScaling,
              ),
            ],
          )
        : Column(
            children: [
              SelectableText(
                'Contact Me :',
                style: GoogleFonts.cairo(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
                textScaler: TextScaler.noScaling,
              ),
              SelectableText(
                'Tel: +963964346124',
                style: GoogleFonts.cairo(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
                textScaler: TextScaler.noScaling,
              ),
              SelectableText(
                'Email: info@mysite.com',
                style: GoogleFonts.cairo(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
                textScaler: TextScaler.noScaling,
              ),
            ],
          );
  }
}
