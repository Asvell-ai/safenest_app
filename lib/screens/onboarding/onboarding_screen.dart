import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'onboard_page1.dart';
import 'onboard_page2.dart';
import 'onboard_page3.dart';


class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  void _nextPage() {
    if (_currentPage < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff111315),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 45),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                3,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 4,

                  width: _currentPage == index ? 46 : 46,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? Colors.white
                        : Color(0xff1D2939),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (value) => setState(() => _currentPage = value),
                children: const [
                  OnboardPage1(),
                  OnboardPage2(),
                  OnboardPage3(),
                ],
              ),
            ),

            const SizedBox(height: 40),

            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: GestureDetector(
                onTap: _nextPage,
                child: Stack(
                  children: [
                    Container(
                      height: 66,
                      width: MediaQuery.of(context).size.width * 0.9,

                      decoration: BoxDecoration(
                        color: const Color(0xff1F2226),
                        borderRadius: BorderRadius.circular(40),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        height: 50,
                        width: _currentPage == 0
                            ? 120
                            : _currentPage == 1
                            ? 210
                            : 320,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF00C16A), Color(0xFF00E980)],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                          borderRadius: BorderRadius.circular(40),
                        ),
                      ),
                    ),
                    Container(
                      height: 56,
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              "Get Started",
                              style: GoogleFonts.quicksand(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Image.asset(
                              "assets/images/icon.png",
                              color: _currentPage == 2
                                  ? const Color.fromRGBO(255, 255, 255, 1)
                                  : null,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
