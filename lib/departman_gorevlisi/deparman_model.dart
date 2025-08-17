// To parse this JSON data, do
//
//     final departmanModel = departmanModelFromMap(jsonString);

import 'package:http/http.dart' as http;
import 'package:meta/meta.dart';
import 'dart:convert';

DepartmanModel departmanModelFromMap(String str) => DepartmanModel.fromMap(json.decode(str));

String departmanModelToMap(DepartmanModel data) => json.encode(data.toMap());

class DepartmanModel {
  final int gbId;
  final DateTime tarih;
  final String magazaPersonelIsim;
  final String durum;
  final String icerik;
  final String dptIsim;
  final int departmanId;

  DepartmanModel({
    required this.gbId,
    required this.tarih,
    required this.magazaPersonelIsim,
    required this.durum,
    required this.icerik,
    required this.dptIsim,
    required this.departmanId,
  });

  factory DepartmanModel.fromMap(Map<String, dynamic> json) => DepartmanModel(
    gbId: json["GB_id"],
    tarih: DateTime.parse(json["Tarih"]),
    magazaPersonelIsim: json["Magaza_personel_isim"],
    durum: json["Durum"],
    icerik: json["Icerik"],
    dptIsim: json["Dpt_isim"],
    departmanId: json["DepartmanId"],
  );

  Map<String, dynamic> toMap() => {
    "GB_id": gbId,
    "Tarih": tarih.toIso8601String(),
    "Magaza_personel_isim": magazaPersonelIsim,
    "Durum": durum,
    "Icerik": icerik,
    "Dpt_isim": dptIsim,
    "DepartmanId": departmanId,
  };
}
Future<List<DepartmanModel>> departmanGBlerial (departmanId) async {
  final http.Response response = await http.post(
    //Uri.parse("https://127.0.0.1:8080/api/testing"),
    Uri.parse("http://localhost:3000/api/DepartmanGorevlisiEkrani"),
    headers: <String, String> {
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: jsonEncode(<String,int>{
      "departmanId" : departmanId
    }),
  );
  var testNow = response.body;
  var newTestNow = jsonDecode(testNow);
  List<DepartmanModel> testingList = (newTestNow[0] as List).map((testMap) =>
      DepartmanModel.fromMap(testMap)).toList();

  return testingList;
}

//Ustlenilme tablosunu dolduran yapı:
Future UstkaydiOlustur (gbId,Dpt_gorevli_id,Ust_tarihi) async {
  final http.Response response = await http.post(
    //Uri.parse("https://127.0.0.1:8080/api/testing"),
    Uri.parse("http://localhost:3000/api/ustlenilmeYarat"),
    headers: <String, String> {
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: jsonEncode(<String,dynamic>{
      "GB_id" : gbId,
      "Dpt_gorevli_id" : Dpt_gorevli_id,
      "Ust_tarihi": Ust_tarihi.toIso8601String(),
    }),
  );
}
