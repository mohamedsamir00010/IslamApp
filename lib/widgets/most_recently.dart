import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Sura {
  String nameAr, nameEn;
  int verses;

  Sura({required this.nameAr, required this.nameEn, required this.verses});
}

// ignore: must_be_immutable
class MostRecently extends StatelessWidget {
  int index = 0;
  MostRecently({super.key, required this.index});
  List<Sura> suras = [
    Sura(nameAr: "البقرة", nameEn: "Al-Baqarah", verses: 286),
    Sura(nameAr: "الفاتحة", nameEn: "Al-Fatihah", verses: 7),
    Sura(nameAr: "آل عمران", nameEn: "Al-'Imran", verses: 200),
    Sura(nameAr: "التوبة ", nameEn: "Al-Tawbah", verses: 128),
    Sura(nameAr: "النجم", nameEn: "An-Najm", verses: 96),
    Sura(nameAr: "القمر", nameEn: "Al-Qamar", verses: 100),
    Sura(nameAr: "الرحمن", nameEn: "Ar-Rahman", verses: 114),
    Sura(nameAr: "الواقعة", nameEn: "Al-Waqiah", verses: 125),
    Sura(nameAr: "الحديد", nameEn: "Al-Hadid", verses: 112),
    Sura(nameAr: "المجادلة", nameEn: "Al-Mujadila", verses: 128),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 17, right: 6, bottom: 7, top: 7),

      // margin: EdgeInsets.only(right: 10),
      width: 283.w,
      height: 150.h,
      margin: EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        color: Color(0xffE2BE7F),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Color(0xffE2BE7F), width: 1),
      ),
      child: Row(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                suras[index].nameAr,
                style: TextStyle(color: Colors.black, fontSize: 24.sp),
              ),
              // SizedBox(
              //   height: 5,
              // ),
              Text(suras[index].nameEn, style: TextStyle(fontSize: 24.sp)),
              Text(
                "${suras[index].verses} verses",
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          Expanded(
            child: Image.asset(
              'assets/images/image_recently_sura.png',
              width: 33.w,
            ),
          ),
        ],
      ),
    );
  }
}
