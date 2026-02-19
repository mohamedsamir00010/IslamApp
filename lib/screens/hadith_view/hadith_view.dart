import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'hadith_details_view.dart';

class HadithView extends StatelessWidget {
  static const String routeName = '/hadith';
  const HadithView({super.key});

  @override
  Widget build(BuildContext context) {
    // final ThemeData theme = Theme.of(context);
    // double height = MediaQuery.of(context).size.height;
    return Padding(
      padding: const EdgeInsets.only(top: 130),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CarouselSlider(
            options: CarouselOptions(
              height: 680.h,
              enableInfiniteScroll: true,
              enlargeCenterPage: true,
            ),
            items: List.generate(50, (index) => index + 1).map((index) {
              return HadithDetailsView(index: index);
            }).toList(),
          ),
        ],
      ),
    );
  }
}
