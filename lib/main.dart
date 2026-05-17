import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:shaher_website/features/home/presentation/cubit/home_cubit.dart';
import 'package:shaher_website/responsive/HomeView.dart';
import 'package:shaher_website/responsive/ProjectView.dart';

void main() async {
  runApp(
    BlocProvider<HomeCubit>(
      create: (context) => HomeCubit(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Shaher Salouci | Architect",
      theme: ThemeData(
        tabBarTheme: TabBarThemeData(
          unselectedLabelColor: Colors.black,
          unselectedLabelStyle: GoogleFonts.cairo(
            fontSize: 14,
            color: Colors.black,
          ),
        ),
        primarySwatch: Colors.grey,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      initialRoute: '/UI',
      routes: {
        '/UI': (context) => HomeView(),
        '/ProjectDetails': (context) => ProjectView(),

      },
    );
  }
}
