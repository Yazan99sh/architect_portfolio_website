import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shaher_website/features/home/presentation/widgets/contact_form_desktop_widget.dart';
import 'package:shaher_website/features/home/presentation/widgets/home_footer.dart';

class Contact extends StatefulWidget {
  Contact(String screenType);

  @override
  _ContactState createState() => _ContactState();
}

class _ContactState extends State<Contact> with TickerProviderStateMixin {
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
              height: 700,
              color: Color.fromRGBO(252, 243, 234, 1),
              child: Row(
                children: [
                  Container(
                    width: 600,
                    child: Column(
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
                          'Tel: +963964346124 - Email: shahersalousi@gmail.com',
                          style: GoogleFonts.cairo(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                          textScaler: TextScaler.noScaling,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Container(
                            width: 500,
                            child: ContactFormDesktopWidget(),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 600,
                    child: Image.asset(
                      'images/contact.jpg',
                      height: 700,
                      width: 600,
                      fit: BoxFit.cover,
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
