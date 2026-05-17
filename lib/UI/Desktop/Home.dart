import 'package:flutter/material.dart';
import 'package:shaher_website/core/network/api_service.dart';
import 'package:shaher_website/features/home/presentation/widgets/home_footer.dart';
import 'package:shaher_website/features/home/presentation/widgets/home_services.dart';
import 'package:shaher_website/features/home/presentation/widgets/home_projects_grid.dart';

class Home extends StatefulWidget {
  final String screenType;

  Home(this.screenType);

  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late Future projectsData;

  @override
  void initState() {
    super.initState();
    projectsData = ApiService().getProjects();
  }

  @override
  Widget build(BuildContext context) {
    double space;
    double serviceWidth;
    if (widget.screenType == 'desk' &&
        MediaQuery.of(context).size.width >= 1308) {
      space = 50.0;
      serviceWidth = 450;
    } else if (widget.screenType == 'tab') {
      space = 10;
      serviceWidth = 225;
    } else {
      space = 35;
      serviceWidth = 300;
    }

    return Stack(
      children: [
        Center(
          child: SingleChildScrollView(
            child: Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    height: 100,
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width * 0.95,
                    child: Padding(
                      padding: EdgeInsets.only(right: space, left: space),
                      child: HomeProjectsGrid(projectsData: projectsData),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 50.0),
                    child: HomeServices(serviceWidth: serviceWidth),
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
