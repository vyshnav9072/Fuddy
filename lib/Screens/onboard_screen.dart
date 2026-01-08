import 'package:flutter/material.dart';
import 'package:fuddy/Screens/login_screen.dart';
import 'package:google_fonts/google_fonts.dart';

class Onbordscreen extends StatefulWidget {
  const Onbordscreen({super.key});

  @override
  State<Onbordscreen> createState() => _OnbordscreenState();
}

class _OnbordscreenState extends State<Onbordscreen> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Container(
          width: size.width,
          height: size.height,
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              colors: [
                Color(0xFFFFE082),
                Colors.white,
              ],
              radius: 0.9,
              center: Alignment(0, -0.3),
            ),
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: size.height * 0.05),

                  /// Image
                  Image.asset(
                    "assets/images/first_onboarding_screen.png",
                    width: size.width * 0.75,
                  ),

                  SizedBox(height: size.height * 0.05),

                  /// Title
                  Text(
                    "Food delivery at doorstep",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w700,
                      fontSize: size.width * 0.055,
                    ),
                  ),

                  SizedBox(height: 10),

                  /// Subtitle
                  Text(
                    "Get yummy delicious food at your service within less time",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: size.width * 0.04,
                      color: Colors.black54,
                    ),
                  ),

                  SizedBox(height: size.height * 0.06),

                  /// Button
                  SizedBox(
                    width: size.width * 0.5,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Get Started",
                        style: TextStyle(fontSize: 16,color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
