import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islam_app/models/api_radio.dart';
import 'package:islam_app/services/radio_sevices.dart';
import 'package:islam_app/widgets/button_radio.dart';

// ignore: must_be_immutable
class RadioView extends StatefulWidget {
  static const String routeName = "radio";

  const RadioView({super.key});

  @override
  State<RadioView> createState() => _RadioViewState();
}

class _RadioViewState extends State<RadioView> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: RadioSevices().getRadios(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text("error: ${snapshot.error}"));
        }

        List<ApiRadio> radios =
            snapshot.data!; //  var/اوList radios = snapshot.data ?? [];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(padding: EdgeInsets.only(top: 177.h)),
            Expanded(
              child: DefaultTabController(
                length: 2,
                child: Column(
                  children: [
                    TabBar(
                      indicatorColor: Colors.white,
                      indicatorWeight: 4,
                      labelColor: Colors.black,
                      unselectedLabelColor: Colors.white,
                      dividerColor: Colors.transparent,
                      tabs: [
                        Container(
                          decoration: BoxDecoration(
                            color: Color(0xffE2BE7F),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          width: double.infinity,
                          child: Tab(text: "Radio"),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: Color(0xffE2BE7F),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          width: double.infinity,
                          child: Tab(text: "Reciters"),
                        ),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Expanded(
                      child: TabBarView(
                        children: [
                          ListView.builder(
                            padding: EdgeInsets.only(top: 0),
                            itemCount: radios.length,
                            itemBuilder: (context, index) =>
                                ButtonRadio(radioModel: radios[index]),
                          ),
                          ListView.builder(
                            padding: EdgeInsets.only(top: 0),
                            itemCount: radios.length,
                            itemBuilder: (context, index) =>
                                ButtonRadio(radioModel: radios[index]),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
