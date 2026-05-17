import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MobileHomeServices extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color.fromRGBO(252, 243, 234, 1),
      width: MediaQuery.of(context).size.width,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(
                right: 16.0, left: 16, top: 16, bottom: 50),
            child: Center(
              child: SelectableText(
                'My Service',
                style: GoogleFonts.cairo(
                    fontSize: 25, fontWeight: FontWeight.bold),
                textScaler: TextScaler.noScaling,
              ),
            ),
          ),
          Image.asset(
            'images/Citys.jpg',
            width: double.maxFinite,
            height: 275,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(25.0),
            child: Container(
              child: Center(
                child: SelectableText(
                  'City planning',
                  style: GoogleFonts.cairo(
                      fontSize: 20, fontWeight: FontWeight.bold),
                  textScaler: TextScaler.noScaling,
                ),
              ),
            ),
          ),
          Image.asset(
            'images/build.jpg',
            width: double.maxFinite,
            height: 275,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(25.0),
            child: Container(
              child: Center(
                child: SelectableText(
                  'Architecting',
                  style: GoogleFonts.cairo(
                      fontSize: 20, fontWeight: FontWeight.bold),
                  textScaler: TextScaler.noScaling,
                ),
              ),
            ),
          ),
          Image.asset(
            'images/Bed.jpg',
            width: double.maxFinite,
            height: 275,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(25.0),
            child: Container(
              child: Center(
                child: SelectableText(
                  'Home Decoration',
                  style: GoogleFonts.cairo(
                      fontSize: 20, fontWeight: FontWeight.bold),
                  textScaler: TextScaler.noScaling,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
