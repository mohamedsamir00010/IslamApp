import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islam_app/screens/layout_veiw.dart';

class OnBoardingScreens extends StatelessWidget {
  static const String routeName = "onboard";
  final List<PageViewModel> pages = [
    PageViewModel(
      title: " ",
      body: "Welcome To Isalmi App",
      image: Center(
        child: Image.asset(
          "assets/images/onboarding1.png",
          height: double.infinity,
        ),
      ),
      decoration: const PageDecoration(
        imageFlex: 2,
        bodyTextStyle: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Color(0xffE2BE7F),
        ),
        pageColor: Color(0xff202020),
      ),
    ),
    PageViewModel(
      title: "Welcome To Islami",
      body: "We Are Very Excited To Have You In Our Community",
      image: Center(
        child: Image.asset(
          "assets/images/onboarding2.png",
          fit: BoxFit.fill,
          width: double.infinity,
        ),
      ),
      decoration: const PageDecoration(
        imageFlex: 4,
        bodyFlex: 3,
        titleTextStyle: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Color(0xffE2BE7F),
        ),
        bodyTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Color(0xffE2BE7F),
        ),
        pageColor: Color(0xff202020),
      ),
    ),
    PageViewModel(
      title: " Reading the Quran",
      body: "Read, and your Lord is the Most Generous",
      image: Center(
        child: Image.asset(
          "assets/images/onboarding3.png",
          fit: BoxFit.fill,
          width: double.infinity,
        ),
      ),
      decoration: const PageDecoration(
        imageFlex: 2,
        titleTextStyle: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Color(0xffE2BE7F),
        ),
        bodyTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Color(0xffE2BE7F),
        ),
        pageColor: Color(0xff202020),
      ),
    ),
    PageViewModel(
      title: "Bearish",
      body: "Praise the name of your Lord, the Most High",
      image: Center(
        child: Image.asset(
          "assets/images/onboarding4.png",
          fit: BoxFit.fill,
          width: double.infinity,
        ),
      ),
      decoration: const PageDecoration(
        imageFlex: 3,
        bodyFlex: 2,
        titleTextStyle: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Color(0xffE2BE7F),
        ),
        bodyTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Color(0xffE2BE7F),
        ),
        pageColor: Color(0xff202020),
      ),
    ),
    PageViewModel(
      title: "Holy Quran Radio",
      body:
          "You can listen to the Holy Quran Radio through the application for free and easily.",
      image: Center(
        child: Image.asset(
          "assets/images/onboarding5.png",
          fit: BoxFit.fill,
          width: double.infinity,
        ),
      ),
      decoration: const PageDecoration(
        imageFlex: 4,
        bodyFlex: 3,
        titleTextStyle: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Color(0xffE2BE7F),
        ),
        bodyTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Color(0xffE2BE7F),
        ),
        pageColor: Color(0xff202020),
      ),
    ),
  ];

  OnBoardingScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: IntroductionScreen(
        globalHeader: Image.asset("assets/images/header logo.png", height: 100),
        globalBackgroundColor: Color(0xff202020),
        bodyPadding: EdgeInsets.only(top: 120),
        pages: pages,
        showBackButton: true,
        back: const Text(
          "Back",
          style: TextStyle(
            fontSize: 16,
            color: Color(0xffE2BE7F),
            fontWeight: FontWeight.bold,
          ),
        ),
        next: const Text(
          "Next",
          style: TextStyle(
            fontSize: 16,
            color: Color(0xffE2BE7F),
            fontWeight: FontWeight.bold,
          ),
        ),
        showSkipButton: true,
        skip: Text(
          "Skip",
          style: TextStyle(
            fontSize: 16,
            color: Color(0xffE2BE7F),
            fontWeight: FontWeight.bold,
          ),
        ),
        done: const Text(
          "Finish",
          style: TextStyle(
            fontSize: 16,
            color: Color(0xffE2BE7F),
            fontWeight: FontWeight.bold,
          ),
        ),

        onDone: () {
          Navigator.pushReplacementNamed(context, LayoutView.routeName);
        },
        dotsFlex: 3,
        dotsDecorator: const DotsDecorator(
          activeShape: BeveledRectangleBorder(),
          activeColor: Color(0xffE2BE7F),
          color: Color(0xff707070),
          size: Size.square(10.0),
          activeSize: Size(25, 10),
        ),
      ),
    );
  }
}
