import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// ignore: must_be_immutable
class SebhaView extends StatefulWidget {
  static const String routeName = "sebha";

  const SebhaView({super.key});

  @override
  State<SebhaView> createState() => _SebhaViewState();
}

class _SebhaViewState extends State<SebhaView> {
  late String tasbehTitle = tasbehList[0];

  List<String> tasbehList = ["سبحان الله", "الحمدلله", "الله أكبر"];

  int counter = 0;

  double turns = 0;

  int zekerNo = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 217.h),
          child: Text(
            "سَبِّحِ اسْمَ رَبِّكَ الأعلى ",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Expanded(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 65),
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Image.asset(
                    "assets/images/sebha_head.png",
                    height: MediaQuery.of(context).size.height * 0.1,
                  ),
                ),
              ),
              Stack(
                children: [
                  Positioned(
                    top: 150.h,
                    left: 66.w,
                    child: AnimatedRotation(
                      turns: turns,
                      duration: Duration(milliseconds: 1000),
                      child: GestureDetector(
                        onTap: () {
                          update_tasbeeh();
                        },
                        child: Image.asset(
                          "assets/images/sebha_body.png",
                          height: 300.h,
                        ),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: 50),
                        Text(
                          tasbehTitle,
                          style: TextStyle(fontSize: 36, color: Colors.white),
                        ),
                        SizedBox(height: 16),
                        Text(
                          counter.toString(),
                          style: TextStyle(fontSize: 36, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ignore: non_constant_identifier_names
  void update_tasbeeh() {
    counter++;
    turns = turns + (pi / 33);
    if (counter == 34) {
      if (zekerNo < 2) {
        zekerNo++;
        tasbehTitle = tasbehList[zekerNo];
      } else {
        zekerNo = 0;
        tasbehTitle = tasbehList[zekerNo];
      }
      counter = 0;
    }
    setState(() {});
  }
}
