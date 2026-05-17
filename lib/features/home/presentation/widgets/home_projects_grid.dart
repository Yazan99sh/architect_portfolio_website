import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:shaher_website/UI/Component/ProjectsCells.dart';


class HomeProjectsGrid extends StatelessWidget {
  final Future projectsData;

  const HomeProjectsGrid({Key? key, required this.projectsData})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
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
            crossAxisCount: 6,
            itemBuilder: (BuildContext context, int index) {
              return ProjectsCells(data[index], index);
            },
            mainAxisSpacing: 16.0,
            crossAxisSpacing: 16.0,
          );
        }
      },
      future: projectsData,
    );
  }
}
