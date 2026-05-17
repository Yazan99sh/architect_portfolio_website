import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shaher_website/features/home/presentation/widgets/contact_details_widget.dart';
import 'package:shaher_website/features/home/presentation/widgets/contact_form_widget.dart';
import 'package:shaher_website/features/home/presentation/widgets/home_footer.dart';

class TabletContact extends StatefulWidget {
  final String screenType;
  TabletContact(this.screenType);
  @override
  _TabletContactState createState() => _TabletContactState();
}

class _TabletContactState extends State<TabletContact> {
  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(25.0),
              child: SelectableText(
                'Get In Touch',
                style: GoogleFonts.cairo(
                  fontSize: 45,
                ),
                textScaler: TextScaler.noScaling,
              ),
            ),
            Container(
              width: 1200,
              color: Color.fromRGBO(252, 243, 234, 1),
              child: Column(
                children: [
                  Container(
                    child: Image.asset(
                      'images/contact.jpg',
                      height: 500,
                      width: double.maxFinite,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(25.0),
                    child: Container(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          ContactDetailsWidget(),
                          Container(height: 16),
                          ContactFormWidget(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            HomeFooter(),
          ],
        ),
      ),
    );
  }
}
