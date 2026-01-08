
import 'package:flutter/material.dart';

import 'package:fuddy/Screens/splash_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    print("widget build function is called");
    return MaterialApp( debugShowCheckedModeBanner: false,
        home: Scaffold(body: SplashScreen()));
  }
}

