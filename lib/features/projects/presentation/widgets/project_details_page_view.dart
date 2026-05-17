import 'package:flutter/material.dart';
import 'package:shaher_website/UI/Component/ProjectDetElements.dart';

class ProjectDetailsPageView extends StatefulWidget {
  final List images;
  final PageController pageController;
  final int initImage;
  final Function(int) onInitImageChanged;

  const ProjectDetailsPageView({
    Key? key,
    required this.images,
    required this.pageController,
    required this.initImage,
    required this.onInitImageChanged,
  }) : super(key: key);

  @override
  _ProjectDetailsPageViewState createState() => _ProjectDetailsPageViewState();
}

class _ProjectDetailsPageViewState extends State<ProjectDetailsPageView> {
  @override
  Widget build(BuildContext context) {
    return PageView.builder(
        controller: widget.pageController,
        onPageChanged: (index) {
          widget.onInitImageChanged(index);
        },
        itemCount: widget.images.length,
        itemBuilder: (context, index) {
          return Stack(children: [
            ProjectDetElements(widget.initImage, widget.images),
            Center(
              child: Row(
                children: [
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: IconButton(
                          icon: Icon(Icons.keyboard_arrow_left),
                          color: Colors.white,
                          disabledColor: Colors.black54,
                          onPressed: widget.initImage == 0
                              ? null
                              : () {
                                  int newImage = widget.initImage - 1;
                                  widget.onInitImageChanged(newImage);
                                  widget.pageController.animateToPage(newImage,
                                      duration: Duration(milliseconds: 450),
                                      curve: Curves.easeIn);
                                },
                          iconSize: 35,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: IconButton(
                          icon: Icon(Icons.keyboard_arrow_right),
                          color: Colors.white,
                          disabledColor: Colors.black54,
                          onPressed: widget.initImage == widget.images.length - 1
                              ? null
                              : () {
                                  int newImage = widget.initImage + 1;
                                  widget.onInitImageChanged(newImage);
                                  widget.pageController.animateToPage(newImage,
                                      duration: Duration(milliseconds: 450),
                                      curve: Curves.easeIn);
                                },
                          iconSize: 35,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          ]);
        });
  }
}
