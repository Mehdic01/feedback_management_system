import 'package:meta/meta.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
//import 'package:fb_sistemi/MagazaPersonelModel/magaza_per_model.dart';

class PersonelModel {
  final String personelAdSoyad;

  PersonelModel({
    required this.personelAdSoyad,
  });

  factory PersonelModel.fromRawJson(String str) => PersonelModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PersonelModel.fromJson(Map<String, dynamic> json) => PersonelModel(
    personelAdSoyad: json["PersonelAdSoyad"],
  );

  Map<String, dynamic> toJson() => {
    "PersonelAdSoyad": personelAdSoyad,
  };
}
Future<List<PersonelModel>> getGonderen (departmanId) async {
  final http.Response response = await http.post(
    //Uri.parse("https://127.0.0.1:8080/api/testing"),
    Uri.parse("http://localhost:3000/api/geriBildirimKisiSecimiDropdown"),
    headers: <String, String> {
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: jsonEncode(<String,int>{
      "departmanId": departmanId, //bu login gelince değişecek
    }),
  );
  var testNow = response.body;
  var newTestNow = jsonDecode(testNow);
  List<PersonelModel> testingList = (newTestNow[0] as List).map((testMap) => PersonelModel.fromJson(testMap)).toList();

  return testingList;
}