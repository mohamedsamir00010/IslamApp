import 'package:dio/dio.dart';
import 'package:islam_app/models/api_radio.dart';

// class RadioSevices {
//   getVoice() async {
//     Dio();
//     Response response = await Dio().get(
//       "https://www.mp3quran.net/api/v3/radios?language=ar",
//     );
//     return response.data;
//   }
// }

class RadioSevices {
  final Dio dio = Dio(); // Dio();

  Future<List<ApiRadio>> getRadios() async {
    try {
      Response response = await dio.get(
        "https://www.mp3quran.net/api/v3/radios?language=ar",
      );

      List list = response.data['radios'];
      return list.map((item) => ApiRadio.fromJson(item)).toList();
    } catch (e) {
      throw Exception("error message: $e");
    }
  }
}
