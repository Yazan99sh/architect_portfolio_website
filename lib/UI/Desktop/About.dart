import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shaher_website/UI/Component/FacebookButton.dart';
import 'package:shaher_website/UI/Component/InstgramButton.dart';
import 'package:url_launcher/url_launcher.dart';

class About extends StatefulWidget {
  final int index;
  final String screenType;
  About(this.index, this.screenType);

  @override
  _AboutState createState() => _AboutState();
}

class _AboutState extends State<About> with TickerProviderStateMixin {
  late ScrollController _controller;
  @override
  void initState() {
    super.initState();
    _controller = ScrollController(
      initialScrollOffset: 0.0,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.index != -1) {
        _controller.animateTo(800,
            duration: Duration(milliseconds: 1000), curve: Curves.easeIn);
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 0.0),
          child: CachedNetworkImage(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            fit: BoxFit.cover,
            placeholder: (context, url) => Image.asset('images/notfound.jpg'),
            imageUrl: 'images/Baraa.jpg',
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 0),
          child: Scrollbar(
            child: SingleChildScrollView(
              primary: widget.index == -1 ? true : false,
              controller: widget.index != -1 ? _controller : null,
              child: Column(
                children: [
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height,
                    child: Center(
                      child: SelectableText(
                        'Shaher Salouci',
                        style: GoogleFonts.cairo(
                            fontSize: 45,
                            color: Colors.white,
                            fontWeight: FontWeight.bold),
                        textScaler: TextScaler.noScaling,
                      ),
                    ),
                  ),
                  Container(
                    color: Colors.grey[50],
                    width: MediaQuery.of(context).size.width,
                    child: Column(
                      children: [
                        Container(
                          height: 75,
                        ),
                        Container(
                          width: double.maxFinite,
                          child: Row(
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(25.0),
                                  child: Container(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          child: Align(
                                            alignment: Alignment.centerLeft,
                                            child: Container(
                                              child: SelectableText(
                                                'My Design Philosophy',
                                                style: GoogleFonts.cairo(
                                                    fontSize: 22,
                                                    fontWeight: FontWeight.bold),
                                                textScaler:
                                                    TextScaler.noScaling,
                                                textAlign: TextAlign.left,
                                              ),
                                            ),
                                          ),
                                        ),
                                        Container(
                                          child: SelectableText(
                                            "Architectural and Urban Design is the elaborate play of public space and spatial space everything comes out of nowhere everything has a destiny and a place in emptiness It is mastered play with volumes under the light He is everything capable of bringing out the beauty of my place The simplest way to reach A large void can hold a smaller void The spatial relationship results from the superposition of an area of ​​its dimensions, and a region of the common space emerges from that Architecture is everything that comes out of nowhere The design comes from an accommodating place and comfortable movement through it In my opinion, a designer and a human being It should contain the convenience features of convenience within the economy We must put ourselves as the customer to serve him and deliver the design idea for his psychological and practical comfort, not to be limited to the profit and personal benefit thinking We can say that knowing is knowledge of existence in the end thanks for reading and spend your precious time in my website.",
                                            style: GoogleFonts.cairo(
                                              fontSize: 18,
                                            ),
                                            textScaler: TextScaler.noScaling,
                                            textAlign: TextAlign.left,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 25.0),
                                  child: CachedNetworkImage(
                                    width: double.maxFinite,
                                    height: 700,
                                    fit: BoxFit.cover,
                                    placeholder: (context, url) =>
                                        Image.asset('images/notfound.jpg'),
                                    imageUrl: 'images/5.jpg',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          height: 75,
                        ),
                        Container(
                          width: double.maxFinite,
                          child: Center(
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: 150, bottom: 100),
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
                                  child: SelectableText(
                                    '©2020 by Yazan Shekh Mohammed. Proudly created with Flutter',
                                    onTap: () {
                                      var url =
                                          'https://yazanshmo.000webhostapp.com/';
                                      launchUrl(Uri.parse(url));
                                    },
                                    style: GoogleFonts.cairo(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold),
                                    textScaler: TextScaler.noScaling,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
