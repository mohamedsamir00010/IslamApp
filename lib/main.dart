import 'package:islam_app/screens/hadith_view/hadith_view.dart';
import 'package:islam_app/screens/onboarding_screens.dart';
import 'package:islam_app/screens/quran/quran_view.dart';
import 'package:islam_app/screens/quran/sura_details.dart';
import 'package:islam_app/screens/radio/radio_view.dart';
import 'package:islam_app/screens/sebha/sebha_view.dart';
import 'package:islam_app/screens/time/time_view.dart';
import 'package:flutter/material.dart';
import 'package:islam_app/screens/layout_veiw.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const IslamApp());
}

class IslamApp extends StatelessWidget {
  const IslamApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,

      child: MaterialApp(
        debugShowCheckedModeBanner: false,

        // home:
        // initialRoute: OnBoardingScreens.routeName,
        home: LayoutView(),
        darkTheme: ThemeData.dark(),
        // theme: ThemeData(primaryColor: Colors.black,primaryColorDark: Colors.black),
        routes: {
          OnBoardingScreens.routeName: (context) => OnBoardingScreens(),
          LayoutView.routeName: (context) => LayoutView(),
          QuranView.routeName: (context) => QuranView(),
          HadithView.routeName: (context) => HadithView(),
          SebhaView.routeName: (context) => SebhaView(),
          RadioView.routeName: (context) => RadioView(),
          TimeView.routeName: (context) => TimeView(),
          SuraDetails.routeName: (context) => SuraDetails(),
        },
      ),
    );
  }
}
