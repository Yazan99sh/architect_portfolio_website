import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:shaher_website/UI/Component/FacebookButton.dart';
import 'package:shaher_website/UI/Component/InstgramButton.dart';

class HomeFooter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      child: Center(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 150, bottom: 100),
              child: Divider(
                color: Colors.black,
                thickness: 1.5,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: Container(
                  width: 75,
                  child: Row(
                    children: [
                      Expanded(child: FacebookButton()),
                      Container(
                        width: 8,
                      ),
                      Expanded(child: InstagramButton()),
                    ],
                  ),
                ),
              ),
            ),
            Center(
              child: InkWell(
                onTap: () {
                  var url = Uri.parse('https://yazanshmo.000webhostapp.com/');
                  launchUrl(url);
                },
                child: Text(
                  '©2020 by Yazan Shekh Mohammed. Proudly created with Flutter',
                  style: GoogleFonts.cairo(
                      fontSize: 16, fontWeight: FontWeight.bold),
                  textScaler: TextScaler.noScaling,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
