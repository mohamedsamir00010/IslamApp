import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islam_app/core/assets/assets.dart';
import 'package:islam_app/models/api_radio.dart';

// ignore: must_be_immutable
class ButtonRadio extends StatefulWidget {
  // int index = 0;
  final ApiRadio radioModel;
  const ButtonRadio({super.key, required this.radioModel});

  @override
  State<ButtonRadio> createState() => _ButtonRadioState();
}

class _ButtonRadioState extends State<ButtonRadio> {
  AudioPlayer audioPlayer = AudioPlayer();

  bool isPlaying = true;
  // List<String> reciters = [
  //   'ahmed huth',
  //   'Akram Alalaqmi',
  //   'Majed Al-Enezi',
  //   'Malik shaibat Alhamed',
  //   "Abd-elbaset abd-elsamad",
  //   'Abdulaziz Alhamed',
  // ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 10.h),
      margin: EdgeInsets.only(bottom: 10.h),
      height: 171.h,
      decoration: BoxDecoration(
        color: Color(0xffE2BE7F),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Opacity(
              opacity: 0.45,
              child: Image.asset(
                Assets.hadithMosqueBg,
                height: 90.h,
                fit: BoxFit.fill,
              ),
            ),
          ),
          Column(
            children: [
              Text(
                "Radio ${widget.radioModel.name}",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: Icon(isPlaying ? Icons.play_arrow : Icons.pause),
                    iconSize: 66,
                    color: Colors.black,
                    onPressed: () async {
                      if (isPlaying) {
                        await audioPlayer.play(
                          UrlSource(widget.radioModel.url!),
                        );
                      } else {
                        await audioPlayer.pause();
                      }
                      setState(() {
                        isPlaying = !isPlaying;
                      });
                    },
                  ),
                  IconButton(
                    iconSize: 30,
                    color: Colors.black,
                    onPressed: () {},
                    icon: Icon(Icons.volume_down),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
