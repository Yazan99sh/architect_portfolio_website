import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shaher_website/core/network/api_service.dart';
import 'package:shaher_website/UI/Component/ProjectsCells.dart';
import 'package:shaher_website/features/home/presentation/widgets/home_footer.dart';
import 'package:shaher_website/features/home/presentation/widgets/mobile_home_services.dart';

class MobileHome extends StatefulWidget {
  @override
  _MobileHomeState createState() => _MobileHomeState();
}

class _MobileHomeState extends State<MobileHome> {
  bool hover = false;
  late Future projectsData;

  @override
  void initState() {
    super.initState();
    projectsData = ApiService().getProjects();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(
          child: SingleChildScrollView(
            child: Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    height: 50,
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width * 0.95,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 16.0, left: 16),
                      child: FutureBuilder(
                        builder: (context, snapshot) {
                          if (snapshot.connectionState == ConnectionState.waiting) {
                            return Center(
                              child: CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation(Colors.black),
                              ),
                            );
                          } else if (snapshot.hasError) {
                            return Center(child: Text('There is no data to show'));
                          } else {
                            List data = snapshot.data as List? ?? [];
                            return MasonryGridView.count(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: data.length,
                              crossAxisCount: 2,
                              itemBuilder: (BuildContext context, int index) {
                                return ProjectsCells(data[index], index);
                              },
                              mainAxisSpacing: 16.0,
                              crossAxisSpacing: 16.0,
                            );
                          }
                        },
                        future: projectsData,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 50.0),
                    child: Container(
                      width: MediaQuery.of(context).size.width,
                      child: Column(
                        children: [
                          Container(
                            height: 450,
                            color: Color.fromRGBO(252, 243, 234, 1),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Container(
                                    width: 150,
                                    height: 150,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(width: 1),
                                      image: DecorationImage(
                                        image: AssetImage('images/BaraaLogo.jpg'),
                                      ),
                                    ),
                                  ),
                                ),
                                SelectableText(
                                  'About Shaher',
                                  style: GoogleFonts.cairo(
                                      fontSize: 30, fontWeight: FontWeight.bold),
                                  textScaler: TextScaler.noScaling,
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: InkWell(
                                    onHover: (hov) {
                                      setState(() {
                                        hover = hov;
                                      });
                                    },
                                    onTap: () {},
                                    child: AnimatedContainer(
                                      width: 150,
                                      height: 50,
                                      decoration: BoxDecoration(
                                        border: Border.all(width: 1),
                                        color: hover ? Colors.black : Colors.white,
                                      ),
                                      child: Center(
                                        child: Text(
                                          'Learn More',
                                          style: GoogleFonts.cairo(
                                              fontSize: 18,
                                              color: hover ? Colors.white : Colors.black),
                                          textScaler: TextScaler.noScaling,
                                        ),
                                      ),
                                      duration: Duration(milliseconds: 125),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Image.asset(
                            'images/Baraa.jpg',
                            width: double.maxFinite,
                            height: 450,
                            fit: BoxFit.cover,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 50.0, bottom: 25),
                    child: MobileHomeServices(),
                  ),
                  HomeFooter(),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
