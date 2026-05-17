
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:shaher_website/UI/Desktop/About.dart';
import 'package:shaher_website/UI/Desktop/Contact.dart';
import 'package:shaher_website/UI/Desktop/Home.dart';
import 'package:shaher_website/UI/Tablet/TabletAbout.dart';
import 'package:shaher_website/UI/Tablet/TabletContact.dart';

class MyHomePage extends StatefulWidget {
  final int? select;
  final String? screenType;

  MyHomePage({Key? key, this.select, this.screenType}) : super(key: key);

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> with TickerProviderStateMixin {
  int currentIndex = 0;
  bool hover = false;
  late ScrollController _scrollController;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    if (widget.select != null) {
      setState(() {
        currentIndex = widget.select!;
      });
    }
    _tabController =
        TabController(length: 3, initialIndex: currentIndex, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        var focus = FocusScope.of(context);
        if (!focus.hasPrimaryFocus) {
          focus.unfocus();
        }
      },
      child: Scaffold(
        body: NestedScrollView(
          controller: _scrollController,
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[
              SliverAppBar(
                snap: true,
                floating: true,
                pinned: false,
                backgroundColor: Colors.grey[50],
                expandedHeight: 95,
                flexibleSpace: Row(
                  children: [
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 16.0),
                              child: InkWell(
                                  onDoubleTap: () {
                                    secretPath();
                                  },
                                  onTap: () {
                                    Navigator.pushNamedAndRemoveUntil(context,
                                        '/UI', (Route<dynamic> route) => false);
                                  },
                                  child: Image.asset(
                                    'images/bf.png',
                                    width: 75,
                                    height: 75,
                                  )),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: Container(
                                width: 150,
                                child: SelectableText(
                                  'Shaher Salouci Architect & Designer',
                                  style: GoogleFonts.cairo(
                                      fontSize: 16,
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold),
                                  minLines: 2,
                                  textAlign: TextAlign.left,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 16.0),
                          child: Container(
                            width: 300,
                            child: TabBar(
                                controller: _tabController,
                                onTap: (index) {
                                  setState(() {
                                    currentIndex = index;
                                  });
                                },
                                indicatorColor: Colors.black,
                                labelStyle: GoogleFonts.cairo(
                                  fontSize: 14,
                                  color: Colors.black,
                                ),
                                tabs: [
                                  Tab(
                                    text: 'Home',
                                  ),
                                  Tab(
                                    text: 'Contact',
                                  ),
                                  Tab(
                                    text: 'About',
                                  ),
                                ]),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ];
          },
          body: Padding(
            padding: const EdgeInsets.only(right: 16, left: 16),
            child: TabBarView(
              children: <Widget>[
                Home(widget.screenType ?? ''),
                widget.screenType == 'desk' &&
                        MediaQuery.of(context).size.width >= 1236
                    ? Contact(widget.screenType ?? '')
                    : TabletContact(widget.screenType ?? ''),
                widget.screenType == 'desk'
                    ? About(widget.select != null ? widget.select! : -1,
                        widget.screenType ?? '')
                    : TabletAbout(widget.select != null ? widget.select! : -1,
                        widget.screenType ?? '')
              ],
              controller: _tabController,
            ),
          ),
        ),
      ),
    );
  }

  void secretPath() {
    var alertDialog = AlertDialog(
      title: Text(
        'Warning!',
        textScaler: TextScaler.noScaling,
        style: GoogleFonts.cairo(
          color: Colors.white,
        ),
      ),
      backgroundColor: Colors.red,
      content: Text(
        'You are walking into forbidden section in the website it is just authorized  for the owner ',
        textScaler: TextScaler.noScaling,
        style: GoogleFonts.cairo(
          color: Colors.white,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).push(PageRouteBuilder(
                pageBuilder: (context, animation, secondAnimation) {
              return Container();
            }, transitionDuration: Duration(milliseconds: 1000),
                transitionsBuilder:
                    (context, animation, secondAnimation, child) {
              animation =
                  CurvedAnimation(curve: Curves.easeIn, parent: animation);
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            }));
          },
          child: Text(
            'Pass',
            textScaler: TextScaler.noScaling,
            style: GoogleFonts.cairo(
              color: Colors.white,
            ),
          ),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            'Close',
            textScaler: TextScaler.noScaling,
            style: GoogleFonts.cairo(
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
    showDialog(context: context, builder: (context) => alertDialog);
  }
}
