import 'package:flutter/material.dart';

class ReviewControls extends StatelessWidget {
  final int initImage;
  final int totalImages;
  final PageController pageController;
  final Function(int) onInitImageChanged;

  const ReviewControls({
    Key? key,
    required this.initImage,
    required this.totalImages,
    required this.pageController,
    required this.onInitImageChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: Icon(Icons.keyboard_arrow_left),
          iconSize: 30,
          disabledColor: Colors.black54,
          color: Colors.black,
          onPressed: initImage == 0
              ? null
              : () {
                  int newImage = initImage - 1;
                  onInitImageChanged(newImage);
                  pageController.animateToPage(newImage,
                      duration: Duration(milliseconds: 1), curve: Curves.easeIn);
                },
        ),
        IconButton(
          icon: Icon(Icons.keyboard_arrow_right),
          iconSize: 30,
          disabledColor: Colors.black54,
          color: Colors.black,
          onPressed: initImage == totalImages - 1
              ? null
              : () {
                  int newImage = initImage + 1;
                  onInitImageChanged(newImage);
                  pageController.animateToPage(newImage,
                      duration: Duration(milliseconds: 1), curve: Curves.easeIn);
                },
        ),
      ],
    );
  }
}
