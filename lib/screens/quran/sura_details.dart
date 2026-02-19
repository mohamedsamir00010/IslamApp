import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islam_app/models/suras.dart';

class SuraDetails extends StatefulWidget {
  static const String routeName = "sura_details";
  const SuraDetails({super.key});

  @override
  State<SuraDetails> createState() => _SuraDetailsState();
}

class _SuraDetailsState extends State<SuraDetails> {
  String thetext = "";
  @override
  @override
  Widget build(BuildContext context) {
    Suras args = ModalRoute.of(context)!.settings.arguments as Suras;
    if (thetext.isEmpty) {
      getAyatSura(args.id);
    }
    return Scaffold(
      backgroundColor: Color(0xff202020).withAlpha(70),
      appBar: AppBar(
        toolbarHeight: 80,
        centerTitle: true,
        title: Text(
          args.nameEnglish,
          style: TextStyle(color: Color(0xffE2BE7F)),
        ),
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(color: Color(0xffE2BE7F)),
      ),
      body: Stack(
        fit: StackFit.expand,
        // alignment: Alignment.center,
        children: [
          Image.asset("assets/images/decor_sura.png", fit: BoxFit.fill),
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(
              textAlign: TextAlign.center,
              args.nameArabic,
              style: TextStyle(
                fontSize: 24.sp,
                color: Color(0xffE2BE7F),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 90, top: 65),
            child: ListView(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 10, left: 20, right: 20),
                  child: Text(
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.center,
                    thetext,
                    style: TextStyle(
                      fontSize: 20.sp,
                      color: Color(0xffE2BE7F),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  getAyatSura(int id) async {
    String text = await rootBundle.loadString('assets/files/quran/$id.txt');
    setState(() {
      thetext = text;
    });
  }
}
