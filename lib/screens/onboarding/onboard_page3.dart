import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardPage3 extends StatefulWidget {
  const OnboardPage3({super.key});

  @override
  State<OnboardPage3> createState() => _OnboardPage3State();
}

class _OnboardPage3State extends State<OnboardPage3> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.only(top: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              children: [
                Text(
                  "Grow Your Attention\nwith our App",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.quicksand(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    height: 1.3,
                  ),
                ),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    "Track your kids in kindergartens just in one place, with a visually appealing mobile app !!",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.quicksand(
                      fontSize: 14,
                      color: Color(0xffE8E8E8),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("assets/images/frame1.png"),
                SizedBox(width: 9),
                Image.asset("assets/images/frame2.png"),
              ],
            ),
            SizedBox(height: 2,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("assets/images/frame3.png"),
                SizedBox(width: 9),
                Image.asset("assets/images/frame4.png"),
              ],
            ),
            SizedBox(height: 5),
            Flexible(
              flex: 3,
              child: Container(
                width: 343,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: const Color(0xff1F2226),
                ),
                child: Padding(
                  padding: EdgeInsets.only(left: 16, right: 16, top: 15),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Kindergarten 01",
                            style: GoogleFonts.quicksand(
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () {},
                                child: SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: SvgPicture.asset(
                                    "assets/icons/volume.svg",
                                  ),
                                ),
                              ),
                              SizedBox(width: 12),

                              GestureDetector(
                                onTap: () {},
                                child: SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: SvgPicture.asset(
                                    "assets/icons/pause.svg",
                                  ),
                                ),
                              ),
                              SizedBox(width: 12),
                              GestureDetector(
                                onTap: () {},
                                
                                child: SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: SvgPicture.asset(
                                    "assets/icons/maximize.svg",
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                       SizedBox(height: 12),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {},
                            child: Container(
                              width: 149.5,
                              height: 36,
                              decoration: BoxDecoration(
                                color: const Color(0xff2D3137),
                                borderRadius: BorderRadius.circular(40),
                              ),
                              alignment: Alignment.center,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SvgPicture.asset("assets/icons/camera.svg"),
                                  SizedBox(width: 3),

                                  Text(
                                    "Screenshot",
                                    style: GoogleFonts.quicksand(
                                      fontSize: 10,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          GestureDetector(
                            onTap: () {},
                            child: Container(
                              width: 149.5,
                              height: 36,
                              decoration: BoxDecoration(
                                color: const Color(0xff2D3137),
                                borderRadius: BorderRadius.circular(40),
                              ),
                              alignment: Alignment.center,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SvgPicture.asset("assets/icons/video.svg"),
                                  SizedBox(width: 3),
                                  Text(
                                    "Recording",
                                    style: GoogleFonts.quicksand(
                                      fontSize: 10,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton.icon(
                        style: const ButtonStyle(
                          fixedSize: WidgetStatePropertyAll(Size(311, 36)),
                          backgroundColor: WidgetStatePropertyAll(
                            Color(0xff00AE66),
                          ),
                        ),
                        onPressed: () {},
                        icon: SvgPicture.asset("assets/icons/play.svg"),
                        label: Text(
                          "Play the video",
                          style: GoogleFonts.quicksand(
                            fontSize: 10,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 15),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
