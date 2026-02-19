import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islam_app/screens/hadith_view/hadith_view.dart';
import 'package:islam_app/screens/quran/quran_view.dart';
import 'package:islam_app/screens/radio/radio_view.dart';
import 'package:islam_app/screens/sebha/sebha_view.dart';
import 'package:islam_app/screens/time/time_view.dart';

class LayoutView extends StatefulWidget {
  static const String routeName = "home";

  const LayoutView({super.key});

  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  int theCurrentIndex = 0;
  List<String> background = [
    "assets/images/back_ground_screens/Quran Screen.png",
    "assets/images/back_ground_screens/Hadith Screen.png",
    "assets/images/back_ground_screens/Sebha Screen.png",
    "assets/images/back_ground_screens/Radio Screen.png",
    "assets/images/back_ground_screens/Time Screen.png",
  ];
  List<Widget> screens = [
    QuranView(),
    HadithView(),
    SebhaView(),
    RadioView(),
    TimeView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(background[theCurrentIndex]),
              fit: BoxFit.cover,
            ),
          ),

          child: Scaffold(
            resizeToAvoidBottomInset: false,
            backgroundColor: Colors.transparent,
            body:
                screens[theCurrentIndex], //************************************* */
            bottomNavigationBar: SizedBox(
              height: 90.h,
              child: BottomNavigationBar(
                type: BottomNavigationBarType.fixed,
                backgroundColor: Color(0xffE2BE7F),
                selectedItemColor: Colors.white,
                selectedLabelStyle: TextStyle(
                  color: Colors.white,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                ),
                showUnselectedLabels: false,
                currentIndex: theCurrentIndex,
                onTap: (index) {
                  setState(() {
                    theCurrentIndex = index;
                  });
                },

                items: [
                  bottomNavigationBarItem(
                    "assets/images/icons/quran_ic.png",
                    "Quran",
                    "assets/images/icons/quran_ic.png",
                  ),
                  bottomNavigationBarItem(
                    "assets/images/icons/hadith_ic.png",
                    "Hadith",
                    "assets/images/icons/hadith_ic.png",
                  ),

                  bottomNavigationBarItem(
                    "assets/images/icons/sebha_ic.png",
                    "Sebha",
                    "assets/images/icons/sebha_ic.png",
                  ),

                  bottomNavigationBarItem(
                    "assets/images/icons/radio_ic.png",
                    "Radio",
                    "assets/images/icons/radio_ic.png",
                  ),
                  bottomNavigationBarItem(
                    "assets/images/icons/time_ic.png",
                    "Time",
                    "assets/images/icons/time_ic.png",
                  ),
                ],
              ),
            ),
          ),
        ),
        Column(
          children: [
            SizedBox(height: 16.h),
            Image.asset(
              "assets/images/back_ground_screens/Header Logo.png",
              width: 291.w,
              height: 171.h,
            ),
          ],
        ),

        // حل اخر Padding(
        //   padding: const EdgeInsets.only(top: 16),
        //   child: Image.asset(
        //     "assets/images/back_ground_screens/Header Logo.png",
        //     width: 291,
        //     height: 171,

        //   ),
        // ),
      ],
    );
  }

  BottomNavigationBarItem bottomNavigationBarItem(
    String image,
    String label,
    String activeImage,
  ) {
    return BottomNavigationBarItem(
      icon: Image.asset(image, color: Colors.black),
      label: label,
      activeIcon: Container(
        padding: EdgeInsets.symmetric(vertical: 2, horizontal: 22),
        decoration: BoxDecoration(
          color: Colors.black38,
          borderRadius: BorderRadius.circular(66),
        ),
        child: Image.asset(activeImage, color: Colors.white),
      ),
    );
  }
}
