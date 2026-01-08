import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fuddy/Screens/onboard_screen.dart';
import 'package:fuddy/constant/images.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() { //this si first calling when this class called
    Future.delayed(Duration(seconds: 3),(){ // this function is called for delay the navigation to a new screen for three seconds
      Navigator.push(context,MaterialPageRoute(builder: (context)=>Onbordscreen()));
    });

     super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(child: Image.asset(AppImages.appLogo)),
    );
  }
}
