import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islam_app/models/suras.dart';
import 'package:islam_app/screens/quran/sura_details.dart';
import 'package:islam_app/widgets/most_recently.dart';

class QuranView extends StatelessWidget {
  static const String routeName = "quran";
  const QuranView({super.key});

  @override
  Widget build(BuildContext context) {
    // double height = MediaQuery.of(context).size.height;
    // double width = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 192.h), //الحل الاخر هوPadding  192من التوب
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: TextField(
            style: TextStyle(
              color: Colors.white,
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
            ),
            decoration: InputDecoration(
              prefixIcon: Image.asset("assets/images/icons/quran_ic.png"),
              hintText: "Sura Name",
              hintStyle: TextStyle(
                color: Colors.white,
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.white),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 21, bottom: 10, top: 20),
          child: Text(
            "Most Recently",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          height: 150.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) => MostRecently(index: index),
            itemCount: 10,
          ),
        ),
        SizedBox(height: 10.h),
        Text(
          "Sura List",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 10.h),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.zero, //*************** */
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    SuraDetails.routeName,
                    arguments: suraList[index],
                  );
                },
                child: ListTile(
                  leading: Stack(
                    alignment: AlignmentDirectional.center,
                    children: [
                      Image.asset("assets/images/icons/sura_icon.png"),
                      Text(
                        "${index + 1}",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  title: Text(
                    suraList[index].nameEnglish,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    "Verses : ${suraList[index].verses}",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  trailing: Text(
                    suraList[index].nameArabic,
                    style: TextStyle(color: Colors.white, fontSize: 20.sp),
                  ),
                ),
              );
            },
            itemCount: suraList.length,
            separatorBuilder: (context, index) => const Divider(),
          ),
        ),
      ],
    );
  }
}
