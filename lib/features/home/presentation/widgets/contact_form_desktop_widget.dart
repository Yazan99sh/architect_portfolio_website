import 'package:flutter/material.dart';
import 'package:another_flushbar/flushbar.dart';
import 'package:shaher_website/UI/Component/ContactMeField.dart';
import 'package:shaher_website/UI/Component/SubmitButton.dart';
import 'package:shaher_website/core/network/api_service.dart';

class ContactFormDesktopWidget extends StatefulWidget {
  @override
  _ContactFormDesktopWidgetState createState() => _ContactFormDesktopWidgetState();
}

class _ContactFormDesktopWidgetState extends State<ContactFormDesktopWidget> {
  final message = TextEditingController();
  final name = TextEditingController();
  final email = TextEditingController();
  final subject = TextEditingController();
  bool msg = false;
  bool eml = false;
  bool nam = false;
  bool sub = false;
  String errorEmail = '';

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [
          Row(
            children: [
              ContactMeField(width: 240, height: 50, hintText: 'Name', controller: name, error: nam),
              Container(width: 10),
              ContactMeField(width: 240, height: 50, hintText: 'Email', controller: email, error: eml),
            ],
          ),
          Container(height: 8),
          ContactMeField(width: 500, height: 50, hintText: 'Subject', controller: subject, error: sub),
          Container(height: 8),
          ContactMeField(width: 500, hintText: 'Type your message here...', maxLine: 4, controller: message, error: msg),
          Container(height: 16),
          SubmitButton(() {
            check(message.text, email.text, name.text, subject.text);
          })
        ],
      ),
    );
  }

  void check(String messageText, String emailText, String nameText, String subjectText) async {
    setState(() {
      msg = messageText.isEmpty;
      nam = nameText.isEmpty;
      sub = subjectText.isEmpty;
      if (emailText.isEmpty) {
        eml = true;
        errorEmail = "Email Can't be Empty";
      } else if (!emailText.contains('@')) {
        eml = true;
        errorEmail = 'Email must Contain a @ ';
      } else {
        eml = false;
      }
    });

    if (!msg && !nam && !eml && !sub) {
      bool suc = await ApiService().sendEmail(messageText, emailText, nameText, subjectText);
      if (suc) {
        Flushbar(
          maxWidth: double.maxFinite,
          flushbarStyle: FlushbarStyle.FLOATING,
          backgroundColor: Colors.green,
          title: 'Response',
          messageText: Text(
            "every thing is good  , enjoy",
            style: TextStyle(color: Colors.white),
            textScaler: TextScaler.noScaling,
          ),
          duration: Duration(seconds: 3),
        )..show(context);
        reset();
      } else {
        Flushbar(
          maxWidth: 825,
          flushbarStyle: FlushbarStyle.FLOATING,
          backgroundColor: Colors.red,
          messageText: Text(
            "Something Went Wrong , Please Try Again",
            style: TextStyle(color: Colors.white),
            textScaler: TextScaler.noScaling,
          ),
          duration: Duration(seconds: 3),
        )..show(context);
      }
    }
  }

  void reset() {
    setState(() {
      message.clear();
      name.clear();
      email.clear();
      subject.clear();
    });
  }
}
