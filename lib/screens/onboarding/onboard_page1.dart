import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardPage1 extends StatefulWidget {
  const OnboardPage1({super.key});

  @override
  State<OnboardPage1> createState() => _OnboardPage1State();
}

class _OnboardPage1State extends State<OnboardPage1> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          Positioned(
            top: -58,
            left: 0,
            right: 0,
            height: 750, 
        
            child: Image.asset(
              "assets/images/background.png",
              fit: BoxFit.fill,
            ),
          ),

          Positioned(
            top: -40.5,
            left: 0,
            right: 0,
            child: Image.asset("assets/images/phone.png", width: 871.91),
          ),

          Positioned(
            left: 14,
            right: 14,
            bottom: -1,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 Text(
                  "Smart Kid’s\nManagement",
                  style: GoogleFonts.quicksand(
                    fontSize: 34,
                    fontWeight: FontWeight.w600,
                    color: Color(0xffffffff),
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "Discover a new easy and practical way to manage and see your Kids with our Mobile App.",
                  style: GoogleFonts.quicksand(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.75),
                   fontWeight: FontWeight.w500
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
