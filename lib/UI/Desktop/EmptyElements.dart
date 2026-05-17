import 'package:flutter/material.dart';

class EmptyElements extends StatefulWidget {
  @override
  _EmptyElementsState createState() => _EmptyElementsState();
}

class _EmptyElementsState extends State<EmptyElements> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 300,
          height: 150,
          child: Column(
            children: [
              Icon(Icons.hourglass_empty,size: 75,),
              SelectableText(
                'Coming Soon',
                style: TextStyle(
                    fontSize: 25,
                    color: Colors.black,
                    fontWeight: FontWeight.bold),
                textScaler: TextScaler.noScaling,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
