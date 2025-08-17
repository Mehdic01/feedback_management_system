// To parse this JSON data, do
//
//     final fbDetayGor = fbDetayGorFromJson(jsonString);

import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

FbDetayGor fbDetayGorFromJson(String str) => FbDetayGor.fromJson(json.decode(str));

String fbDetayGorToJson(FbDetayGor data) => json.encode(data.toJson());

class FbDetayGor {
  DateTime? tarih;
  int? tipi;
  String? tur;
  String? durum;
  String? icerik;
  String? magazaId;
  //int? magazaPerId;
  String? magazaPersonelIsim;
  int? gbId;
  bool? gonderen;
  String? modelNo;
  int? siparisNo;
  bool?  urunTipi;
  int? dptId;
  String? dptIsim;

  FbDetayGor({
    this.tarih,
    this.tipi,
    this.tur,
    this.durum,
    this.icerik,
    this.magazaId,
    //this.magazaPerId,
    this.magazaPersonelIsim,
    this.gbId,
    this.gonderen,
    this.modelNo,
    this.siparisNo,
    this.urunTipi,
    this.dptId,
    this.dptIsim,
  });

  factory FbDetayGor.fromJson(Map<String, dynamic> json) => FbDetayGor(
    tarih: json["Tarih"] == null ? null : DateTime.parse(json["Tarih"]),
    tipi: json["Tipi"],
    tur: json["Tur"],
    durum: json["Durum"],
    icerik: json["Icerik"],
    magazaId: json["Magaza_isim"],
    //magazaPerId: json["Magaza_per_id"],
    magazaPersonelIsim: json["Magaza_personel_isim"],
    gbId: json["GB_id"],
    gonderen: json["Gonderen"],
    modelNo: json["Model_no"],
    siparisNo: json["Siparis_no"],
    urunTipi: json["Urun_tipi"],
    dptId: json["Dpt_id"],
    dptIsim: json["Dpt_isim"],
  );

  Map<String, dynamic> toJson() => {
    "Tarih": tarih?.toIso8601String(),
    "Tipi": tipi,
    "Tur": tur,
    "Durum": durum,
    "Icerik": icerik,
    "Magaza_isim": magazaId,
    //"Magaza_per_id": magazaPerId,
    "Magaza_personel_isim": magazaPersonelIsim,
    "GB_id": gbId,
    "Gonderen": gonderen,
    "Model_no": modelNo,
    "Siparis_no": siparisNo,
    "Urun_tipi": urunTipi,
    "Dpt_id": dptId,
    "Dpt_isim": dptIsim,
  };
}

Future<List<FbDetayGor>> fbGosterDetay (gbID) async {
  final http.Response response = await http.post(
    //Uri.parse("https://127.0.0.1:8080/api/testing"),
    Uri.parse("http://localhost:3000/api/geriBildirimDetayGoster"),
    headers: <String, String> {
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: jsonEncode(<String,int>{
      "GB_id": gbID
    }),
  );
  //var testingList;
  debugPrint("request successful");
  var testNow = response.body;
  var newTestNow = jsonDecode(testNow);
  debugPrint("jsonDecode successful");

  List<FbDetayGor> testingList = (newTestNow[0] as List).map((testMap) =>
      FbDetayGor.fromJson(testMap)).toList();



  debugPrint("list initialised");

  return testingList;
}

// To parse this JSON data, do
//
//     final fbTipiDetayi = fbTipiDetayiFromJson(jsonString);


// To parse this JSON data, do
//
//     final fbTipiDetayi = fbTipiDetayiFromJson(jsonString);

// To parse this JSON data, do
//
//     final fbTipiDetayi = fbTipiDetayiFromJson(jsonString);

FbTipiDetayi fbTipiDetayiFromJson(String str) => FbTipiDetayi.fromJson(json.decode(str));

String fbTipiDetayiToJson(FbTipiDetayi data) => json.encode(data.toJson());

class FbTipiDetayi {
  final int? departmanAlanId;
  final String? dptIsim;
  final int? urunAlanId;
  final String? urunAlanAd;

  FbTipiDetayi({
    this.departmanAlanId,
    this.dptIsim,
    this.urunAlanId,
    this.urunAlanAd,
  });

  factory FbTipiDetayi.fromJson(Map<String, dynamic> json) => FbTipiDetayi(
    departmanAlanId: json["Departman_Alan_id"],
    dptIsim: json["Dpt_isim"],
    urunAlanId: json["Urun_Alan_id"],
    urunAlanAd: json["Urun_Alan_Adı"],
  );

  Map<String, dynamic> toJson() => {
    "Departman_Alan_id": departmanAlanId,
    "Dpt_isim": dptIsim,
    "Urun_Alan_id": urunAlanId,
    "Urun_Alan_Adı": urunAlanAd,
  };
}

Future<List<FbTipiDetayi>> fbGosterTipiDetay (gbID) async {

  final http.Response response = await http.post(
    //Uri.parse("https://127.0.0.1:8080/api/testing"),
    Uri.parse("http://localhost:3000/api/tipiDetayiAl"),
    headers: <String, String> {
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: jsonEncode(<String,int>{
      "GB_id": gbID
    }),
  );
  var testNow = response.body;
  var newTestNow = jsonDecode(testNow);
  List<FbTipiDetayi> testingList = (newTestNow[0] as List).map((testMap) => FbTipiDetayi.fromJson(testMap)).toList();
  //List<FbTipiDetayi> testingList = (newTestNow[0] as List).map((testMap) => FbTipiDetayi.fromJson(testMap)).toList();
  return testingList;


}

