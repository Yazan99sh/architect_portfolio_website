import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:shaher_website/UI/Component/ProjectDetElements.dart';

class ProjectDetailsGrid extends StatefulWidget {
  final List images;
  final ScrollController scrollController;
  final bool arrows;
  final double off;
  final String message;
  final Function(double) onOffChanged;

  const ProjectDetailsGrid({
    Key? key,
    required this.images,
    required this.scrollController,
    required this.arrows,
    required this.off,
    required this.message,
    required this.onOffChanged,
  }) : super(key: key);

  @override
  _ProjectDetailsGridState createState() => _ProjectDetailsGridState();
}

class _ProjectDetailsGridState extends State<ProjectDetailsGrid> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        MasonryGridView.count(
          controller: widget.scrollController,
          scrollDirection: Axis.horizontal,
          crossAxisCount: widget.images.length,
          itemCount: widget.images.length,
          itemBuilder: (BuildContext context, int index) {
            return ProjectDetElements(index, widget.images);
          },
          mainAxisSpacing: 5,
          crossAxisSpacing: 5,
        ),
        widget.arrows
            ? Padding(
                padding: const EdgeInsets.all(30.0),
                child: Row(
                  children: [
                    widget.off > 0.0
                        ? Expanded(
                            child: Align(
                            alignment: Alignment.centerLeft,
                            child: IconButton(
                              icon: Icon(
                                Icons.arrow_back_ios,
                                size: 30,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                double newOff = widget.off -
                                    MediaQuery.of(context).size.width;
                                widget.scrollController.animateTo(newOff,
                                    duration: Duration(milliseconds: 1000),
                                    curve: Curves.easeIn);
                                widget.onOffChanged(newOff);
                              },
                            ),
                          ))
                        : Container(),
                    widget.message != "reach the bottom"
                        ? Expanded(
                            child: Align(
                            alignment: Alignment.centerRight,
                            child: IconButton(
                              icon: Icon(
                                Icons.arrow_forward_ios,
                                size: 30,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                double newOff = widget.off +
                                    MediaQuery.of(context).size.width;
                                widget.scrollController.animateTo(newOff,
                                    duration: Duration(milliseconds: 1000),
                                    curve: Curves.easeIn);
                                widget.onOffChanged(newOff);
                              },
                            ),
                          ))
                        : Container(),
                  ],
                ),
              )
            : Container(),
      ],
    );
  }
}
