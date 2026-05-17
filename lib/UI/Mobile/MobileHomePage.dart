



import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

import 'package:shaher_website/UI/Mobile/MobileAbout.dart';
import 'package:shaher_website/UI/Mobile/MobileHome.dart';
import 'package:shaher_website/UI/Tablet/TabletContact.dart';

class MobileHomePage extends StatefulWidget {
  final int? select;
  final String? screenType;
  @override
  _MobileHomePageState createState() => _MobileHomePageState();
  MobileHomePage({Key? key, this.select, this.screenType}) : super(key: key);
}

class _MobileHomePageState extends State<MobileHomePage>
    with TickerProviderStateMixin {
  var hMax;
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
        drawer: Drawer(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    currentIndex = 0;
                  });
                  _tabController.animateTo(currentIndex);
                },
                child: Text('Home',
                    style: GoogleFonts.cairo(
                      fontSize: 18,
                    )),
              ),
              Container(height: 25),
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    currentIndex = 1;
                  });
                  _tabController.animateTo(currentIndex);
                },
                child: Text('Contact',
                    style: GoogleFonts.cairo(
                      fontSize: 18,
                    )),
              ),
              Container(height: 25),
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    currentIndex = 2;
                  });
                  _tabController.animateTo(currentIndex);
                },
                child: Text('About',
                    style: GoogleFonts.cairo(
                      fontSize: 18,
                    )),
              ),
            ],
          ),
        ),
        body: NestedScrollView(
          controller: _scrollController,
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[
              SliverAppBar(
                snap: true,
                floating: true,
                pinned: false,
                backgroundColor: Colors.grey[50],
                expandedHeight: 65,
                title: Row(
                  children: [
                    InkWell(
                      onDoubleTap: () {
                        secretPath();
                      },
                      onTap: () {
                        Navigator.pushNamedAndRemoveUntil(
                            context, '/UI', (Route<dynamic> route) => false);
                      },
                      child: Image.asset(
                        'images/bf.png',
                        width: 50,
                        height: 50,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: Container(
                        child: SelectableText(
                          'Shaher Salouci \n Architect & Designer',
                          style: GoogleFonts.cairo(
                              fontSize: 14,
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
            ];
          },
          body: Padding(
            padding: const EdgeInsets.only(right: 16, left: 16),
            child: TabBarView(
              physics: NeverScrollableScrollPhysics(),
              children: <Widget>[
                MobileHome(),
                TabletContact(widget.screenType ?? ''),
                MobileAbout(
                    widget.select != null ? widget.select! : -1, widget.screenType ?? ''),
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
              animation = CurvedAnimation(
                  curve: Curves.easeIn, parent: animation);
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
