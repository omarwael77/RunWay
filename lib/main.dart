import 'package:flutter/material.dart';

import 'package:runaway/features/Home/View/Home.dart';
import 'package:runaway/features/splashView/splashView.dart';


void main() {
  runApp(const Runway());
}

class Runway extends StatelessWidget {
  const Runway({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Splash());
  
  }
}
