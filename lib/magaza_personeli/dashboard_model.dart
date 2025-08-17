// To parse this JSON data, do
//
//     final dashboardBilgi = dashboardBilgiFromMap(jsonString);

import 'package:http/http.dart' as http;
import 'package:meta/meta.dart';
import 'dart:convert';

DashboardBilgi dashboardBilgiFromMap(String str) => DashboardBilgi.fromMap(json.decode(str));

String dashboardBilgiToMap(DashboardBilgi data) => json.encode(data.toMap());

class DashboardBilgi {
   String personelAdSoyad;
   int totalCalisanSayisi;
   int totalTamamlandi;
   int totalTaslak;
   int totalIsleniyor;
   int kacAdetPersonel;
   int kacAdetMusteri;
   int magazaGeriBildirimSayisi;
   int tumMagazalarGeriBildirimSayisi;

  DashboardBilgi({
    required this.personelAdSoyad,
    required this.totalCalisanSayisi,
    required this.totalTamamlandi,
    required this.totalTaslak,
    required this.totalIsleniyor,
    required this.kacAdetPersonel,
    required this.kacAdetMusteri,
    required this.magazaGeriBildirimSayisi,
    required this.tumMagazalarGeriBildirimSayisi,
  });

  factory DashboardBilgi.fromMap(Map<String, dynamic> json) => DashboardBilgi(
    personelAdSoyad: json["PersonelAdSoyad"],
    totalCalisanSayisi: json["totalCalisanSayisi"],
    totalTamamlandi: json["totalTamamlandi"],
    totalTaslak: json["totalTaslak"],
    totalIsleniyor: json["totalIsleniyor"],
    kacAdetPersonel: json["kacAdetPersonel"],
    kacAdetMusteri: json["kacAdetMusteri"],
    magazaGeriBildirimSayisi: json["magazaGeriBildirimSayisi"],
    tumMagazalarGeriBildirimSayisi: json["tumMagazalarGeriBildirimSayisi"],
  );

  Map<String, dynamic> toMap() => {
    "PersonelAdSoyad": personelAdSoyad,
    "totalCalisanSayisi": totalCalisanSayisi,
    "totalTamamlandi": totalTamamlandi,
    "totalTaslak": totalTaslak,
    "totalIsleniyor": totalIsleniyor,
    "kacAdetPersonel": kacAdetPersonel,
    "kacAdetMusteri": kacAdetMusteri,
    "magazaGeriBildirimSayisi": magazaGeriBildirimSayisi,
    "tumMagazalarGeriBildirimSayisi": tumMagazalarGeriBildirimSayisi,
  };
}


Future<List<DashboardBilgi>> dashboardbilgileriAl (departmanId,personelId,personelAdSoyad) async {
  final http.Response response = await http.post(
    //Uri.parse("https://127.0.0.1:8080/api/testing"),
    Uri.parse("http://localhost:3000/api/getDashboardInformation"),
    headers: <String, String> {
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: jsonEncode(<String,dynamic>{
      "departmanId": departmanId,
      "personelId": personelId,
      "personelAdSoyad": personelAdSoyad
    }),
  );
  var testNow = response.body;
  var newTestNow = jsonDecode(testNow);
  List<DashboardBilgi> testingList = (newTestNow[0] as List).map((testMap) =>
      DashboardBilgi.fromMap(testMap)).toList();
  return testingList;
}