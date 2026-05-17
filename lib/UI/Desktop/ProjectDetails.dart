import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shaher_website/features/home/presentation/cubit/home_cubit.dart';
import 'package:shaher_website/features/projects/presentation/widgets/project_details_grid.dart';
import 'package:shaher_website/features/projects/presentation/widgets/project_details_page_view.dart';

class ProjectDetails extends StatefulWidget {
  final String screenType;
  final List images;
  ProjectDetails(this.screenType, this.images);

  @override
  _ProjectDetailsState createState() => _ProjectDetailsState();
}

class _ProjectDetailsState extends State<ProjectDetails> {
  ScrollController _scrollController = ScrollController();
  var cellSize;
  var cellOSize;
  double off = 0;
  bool arrows = true;
  String message = "";
  late PageController pageController;
  int initImage = 0;

  @override
  void initState() {
    super.initState();
    pageController = PageController();
    if (context.read<HomeCubit>().state.selectedTab != -1) {
      initImage = context.read<HomeCubit>().state.selectedTab;
    }
    _scrollController.addListener(() {
      if (_scrollController.position.atEdge) {
        if (_scrollController.position.pixels == 0) {
          setState(() {
            message = "reach the top";
          });
        } else {
          setState(() {
            message = "reach the bottom";
          });
        }
      } else {
        setState(() {
          message = "";
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final data = context.read<HomeCubit>().state.projectData;
    final projectNumber = context.read<HomeCubit>().state.tappedProjectIndex + 1;
    var pad;

    if (widget.screenType == 'Desktop') {
      cellSize = widget.images.length;
      cellOSize = widget.images.length;
      pad = 50.0;
    } else {
      pad = 16.0;
      cellSize = widget.images.length;
      cellOSize = widget.images.length;
    }

    if (context.read<HomeCubit>().state.selectedTab != -1) {
      if (pageController.hasClients) {
        pageController.jumpToPage(initImage);
      }
    }

    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          width: MediaQuery.of(context).size.width,
          child: Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 16.0),
                        child: InkWell(
                          onTap: () {
                            Navigator.pushNamedAndRemoveUntil(
                                context, '/UI', (Route<dynamic> route) => false);
                          },
                          child: Image.asset(
                            'images/bf.png',
                            width: 75,
                            height: 75,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 16.0),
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
                      ),
                    ],
                  ),
                ),
                Container(height: 50),
                Padding(
                  padding: EdgeInsets.all(pad),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.8,
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SelectableText(
                              'Project $projectNumber',
                              style: GoogleFonts.cairo(
                                  fontSize: 30,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold),
                              textScaler: TextScaler.noScaling,
                              textAlign: TextAlign.left,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 25),
                              child: SelectableText(
                                "${data['title']}",
                                style: GoogleFonts.cairo(
                                    fontSize: 18,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold),
                                minLines: 2,
                                textAlign: TextAlign.left,
                              ),
                            ),
                            SelectableText(
                              "${data['info']}",
                              style: GoogleFonts.cairo(
                                  fontSize: 16,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold),
                              minLines: 2,
                              textAlign: TextAlign.left,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(pad),
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: 650,
                    child: widget.screenType == 'Desktop'
                        ? ProjectDetailsGrid(
                            images: widget.images,
                            scrollController: _scrollController,
                            arrows: arrows,
                            off: off,
                            message: message,
                            onOffChanged: (val) {
                              setState(() {
                                off = val;
                              });
                            },
                          )
                        : ProjectDetailsPageView(
                            images: widget.images,
                            pageController: pageController,
                            initImage: initImage,
                            onInitImageChanged: (val) {
                              setState(() {
                                initImage = val;
                              });
                            },
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
