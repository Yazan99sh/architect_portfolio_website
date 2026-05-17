import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shaher_website/core/network/api_service.dart';
import 'package:shaher_website/UI/Desktop/EmptyElements.dart';
import 'package:shaher_website/UI/Desktop/ProjectDetails.dart';
import 'package:shaher_website/features/home/presentation/cubit/home_cubit.dart';
import 'package:shaher_website/responsive/ScreenTypeLayout.dart';
import 'OrientationLayout.dart';

class ProjectView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final data = context.read<HomeCubit>().state.projectData;
    return FutureBuilder(
      future: ApiService().getImages(data['title']),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Container(
            width: 65,
            height: 65,
            child: Center(
              child: CircularProgressIndicator(),
            ),
          );
        } else if (snapshot.hasError) {
          return Container();
        } else {
          List imagesList = snapshot.data as List? ?? [];
          if (imagesList.length > 0)
            return ScreenTypeLayout(
              mobile: OrientationLayout(
                portrait: ProjectDetails('tablet', imagesList),
                landscape: ProjectDetails('tablet', imagesList),
              ),
              tablet: ProjectDetails('tablet', imagesList),
              desktop: ProjectDetails('Desktop', imagesList),
            );
          else {
            return EmptyElements();
          }
        }
      },
    );
  }
}
