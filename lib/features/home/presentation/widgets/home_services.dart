import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeServices extends StatelessWidget {
  final double serviceWidth;

  const HomeServices({Key? key, required this.serviceWidth}) : super(key: key);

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
                    fontSize: 40, fontWeight: FontWeight.bold),
                textScaler: TextScaler.noScaling,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: Image.asset(
                    'images/Citys.jpg',
                    width: double.maxFinite,
                    height: serviceWidth,
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      right: 16.0,
                      left: 16,
                    ),
                    child: Image.asset(
                      'images/build.jpg',
                      width: double.maxFinite,
                      height: serviceWidth,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Expanded(
                  child: Image.asset(
                    'images/Bed.jpg',
                    width: double.maxFinite,
                    height: serviceWidth,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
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
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      right: 16.0,
                      left: 16,
                    ),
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
                ),
                Expanded(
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
          ),
          Container(
            height: 66,
          ),
        ],
      ),
    );
  }
}
