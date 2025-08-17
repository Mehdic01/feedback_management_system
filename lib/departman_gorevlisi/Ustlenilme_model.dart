// To parse this JSON data, do
//
//     final ustlenilmeModel = ustlenilmeModelFromMap(jsonString);

import 'package:http/http.dart' as http;
import 'package:meta/meta.dart';
import 'dart:convert';

UstlenilmeModel ustlenilmeModelFromMap(String str) => UstlenilmeModel.fromMap(json.decode(str));

String ustlenilmeModelToMap(UstlenilmeModel data) => json.encode(data.toMap());

class UstlenilmeModel {
  final int gbId;
  final DateTime tarih;
  final String magazaPersonelIsim;
  final String durum;
  final String icerik;
  final String dptIsim;
  final int dptGorevliId;

  UstlenilmeModel({
    required this.gbId,
    required this.tarih,
    required this.magazaPersonelIsim,
    required this.durum,
    required this.icerik,
    required this.dptIsim,
    required this.dptGorevliId,
  });

  factory UstlenilmeModel.fromMap(Map<String, dynamic> json) => UstlenilmeModel(
    gbId: json["GB_id"],
    tarih: DateTime.parse(json["Tarih"]),
    magazaPersonelIsim: json["Magaza_personel_isim"],
    durum: json["Durum"],
    icerik: json["Icerik"],
    dptIsim: json["Dpt_isim"],
    dptGorevliId: json["Dpt_gorevli_id"],
  );

  Map<String, dynamic> toMap() => {
    "GB_id": gbId,
    "Tarih": tarih.toIso8601String(),
    "Magaza_personel_isim": magazaPersonelIsim,
    "Durum": durum,
    "Icerik": icerik,
    "Dpt_isim": dptIsim,
    "Dpt_gorevli_id": dptGorevliId,
  };
}


Future<List<UstlenilmeModel>> ustlenilmekaydiniAl (departmanId) async {
  final http.Response response = await http.post(
    //Uri.parse("https://127.0.0.1:8080/api/testing"),
    Uri.parse("http://localhost:3000/api/ustlenilmeGoster"),
    headers: <String, String> {
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: jsonEncode(<String,int>{
      "departmanId" : departmanId
    }),
  );
  var testNow = response.body;
  var newTestNow = jsonDecode(testNow);
  List<UstlenilmeModel> testingList = (newTestNow[0] as List).map((testMap) =>
      UstlenilmeModel.fromMap(testMap)).toList();

  return testingList;
}
