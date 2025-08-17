// To parse this JSON data, do
//
//     final gosterilecekFeedback = gosterilecekFeedbackFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

GosterilecekFeedback gosterilecekFeedbackFromJson(String str) => GosterilecekFeedback.fromJson(json.decode(str));

String gosterilecekFeedbackToJson(GosterilecekFeedback data) => json.encode(data.toJson());

class GosterilecekFeedback {
  final int gbId;
  final DateTime tarih;
  final String tur;
  final String durum;
  final String icerik;
  final int magazaId;
  //final int magazaPerId;
  final bool gonderen;
  final String calisan;
  final String magaza;

  GosterilecekFeedback({
    required this.gbId,
    required this.tarih,
    required this.tur,
    required this.durum,
    required this.icerik,
    required this.magazaId,
    //required this.magazaPerId,
    required this.gonderen,
    required this.calisan,
    required this.magaza,
  });

  factory GosterilecekFeedback.fromJson(Map<String, dynamic> json) => GosterilecekFeedback(
    gbId: json["GB_id"],
    tarih: DateTime.parse(json["Tarih"]),
    tur: json["Tur"],
    durum: json["Durum"],
    icerik: json["Icerik"],
    magazaId: json["Magaza_id"],
    //magazaPerId: json["Magaza_per_id"],
    gonderen: json["Gonderen"],
    calisan: json["Calisan"],
    magaza: json["Magaza"],
  );

  Map<String, dynamic> toJson() => {
    "GB_id": gbId,
    "Tarih": tarih.toIso8601String(),
    "Tur": tur,
    "Durum": durum,
    "Icerik": icerik,
    "Magaza_id": magazaId,
    //"Magaza_per_id": magazaPerId,
    "Gonderen": gonderen,
    "Calisan": calisan,
    "Magaza": magaza,
  };
}

Future<List<GosterilecekFeedback>> gosterilecekFeedbackleriAl (departmanId) async {
  final http.Response response = await http.post(
    //Uri.parse("https://127.0.0.1:8080/api/testing"),
    Uri.parse("http://localhost:3000/api/getMagazaPersoneliScreen"),
    headers: <String, String> {
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: jsonEncode(<String,int>{
      "magazaId": departmanId
    }),
  );
  var testNow = response.body;
  var newTestNow = jsonDecode(testNow);
  List<GosterilecekFeedback> testingList = (newTestNow[0] as List).map((testMap) =>
      GosterilecekFeedback.fromJson(testMap)).toList();

  return testingList;
}

Future<List<GosterilecekFeedback>> geriBildirimiSil (gbId) async {
  final http.Response response = await http.post(
    //Uri.parse("https://127.0.0.1:8080/api/testing"),
    Uri.parse("http://localhost:3000/api/magazaPersoneliSilmeButonu"),
    headers: <String, String> {
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: jsonEncode(<String,int>{
      "GB_id": gbId
    }),
  );
  var testNow = response.body;
  var newTestNow = jsonDecode(testNow);
  List<GosterilecekFeedback> testingList = (newTestNow[0] as List).map((testMap) =>
      GosterilecekFeedback.fromJson(testMap)).toList();

  return testingList;
}