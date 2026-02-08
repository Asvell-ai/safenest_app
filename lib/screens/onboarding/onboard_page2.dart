import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardPage2 extends StatefulWidget {
  const OnboardPage2({super.key});

  @override
  State<OnboardPage2> createState() => _OnboardPage2State();
}

class _OnboardPage2State extends State<OnboardPage2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff111315),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              const SizedBox(height: 56),
              Text(
                "Manage Your\nKids Effortlessly",
                style: GoogleFonts.quicksand(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  "Track your kids in kindergartens just in one place, with a visually appealing mobile app !!!",
                  style: GoogleFonts.quicksand(
                    fontSize: 14,
                    color: const Color(0xffE8E8E8),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: 343,
                decoration: BoxDecoration(
                  color: const Color(0xff1F2226),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 16, top: 8),
                      child: Row(
                        children: [
                          Text(
                            "Kindegarten 01",
                            style: GoogleFonts.quicksand(
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            onPressed: () {},
                            icon: SvgPicture.asset("assets/icons/play.svg"),
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.menu, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 16),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              
                            },
                            child: Container(
                              width: 161,
                              height: 29,
                              decoration: BoxDecoration(
                                color: const Color(0xff392728),
                                borderRadius: BorderRadius.circular(40),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                "Device is Offline",
                                style: GoogleFonts.quicksand(
                                  fontSize: 10,
                                  color: const Color(0xffF74C39),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(width: 10),
                          GestureDetector(
                            onTap: () {},
                            child: Container(
                              width: 142,
                              height: 29,
                              decoration: BoxDecoration(
                                color: const Color(0xff2D3137),
                                borderRadius: BorderRadius.circular(40),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                "Local Device",
                                style: GoogleFonts.quicksand(
                                  fontSize: 10,
                                  color:  Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: [
                            Image.asset("assets/images/offline.png"),
                            const SizedBox(width: 8),
                            Image.asset("assets/images/offline.png"),
                            const SizedBox(width: 8),
                            Image.asset("assets/images/offline.png"),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 12),
                    ElevatedButton(
                      style: ButtonStyle(
                        fixedSize: WidgetStatePropertyAll(Size(311, 36)),
                        backgroundColor: WidgetStatePropertyAll(
                          Color(0xff00AE66),
                        ),
                      ),
                      onPressed: () {},
                      child: Text(
                        "View All Cameras",
                        style: TextStyle(fontSize: 10, color: Colors.white),
                      ),
                    ),
                    SizedBox(height: 15),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
