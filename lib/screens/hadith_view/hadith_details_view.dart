import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islam_app/models/hadith_data.dart';

class HadithDetailsView extends StatefulWidget {
  final int index;
  const HadithDetailsView({super.key, required this.index});

  @override
  State<HadithDetailsView> createState() => _HadithDetailsViewState();
}

class _HadithDetailsViewState extends State<HadithDetailsView> {
  HadithData? hadithData;
  @override
  void initState() {
    super.initState();
    loadHadithFromAssets(widget.index);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 30),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Color(0xffE2BE7F),
      ),
      child: hadithData == null
          ? Center(child: CircularProgressIndicator(color: Colors.black))
          : Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 80),
                  child: Image.asset(
                    "assets/images/hadith_card_img.png",
                    width: 265.w,
                    height: 300.h,
                    alignment: Alignment.topRight,
                  ),
                ),
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/images/hadith_left_corner.png",
                            height: 80.h,
                            width: 92.w,
                          ),
                          Expanded(
                            child: Text(
                              hadithData!.title,
                              style: TextStyle(
                                fontSize: 22.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          Image.asset(
                            "assets/images/hadith_right_corner.png",
                            height: 80.h,
                            width: 92.w,
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: SingleChildScrollView(
                          child: Text(
                            hadithData!.content,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 20.sp,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Opacity(
                      opacity: .9,
                      child: Image.asset(
                        "assets/images/hadith_mosque_bg.png",
                        height: 80.h,
                        width: double.infinity,
                        fit: BoxFit.fill,
                      ),
                    ),
                  ],
                ),
              ],
            ),
    );
  }

  Future<void> loadHadithFromAssets(int index) async {
    String hadithContent = await rootBundle.loadString(
      "assets/files/hadith/h$index.txt",
    );
    String title = hadithContent.substring(0, hadithContent.indexOf("\n"));
    String content = hadithContent.substring(hadithContent.indexOf("\n") + 1);
    hadithData = HadithData(title: title, content: content);

    /* List hadithLines= hadithContent.split("\n");
   for(int i=0 ; i<hadithLines.length ; i++) {
     String title = hadithLines[0];
     if(hadithLines[i] !=0) {String content = hadithLines[i];}*/
    setState(() {});
  }
}
