import 'package:meta/meta.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class UrunAlanModel {
  final int urunAlanId;
  final String alanAd;
  final bool aktifPasifMi;

  UrunAlanModel({
    required this.urunAlanId,
    required this.alanAd,
    required this.aktifPasifMi,
  });

  factory UrunAlanModel.fromRawJson(String str) => UrunAlanModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UrunAlanModel.fromJson(Map<String, dynamic> json) => UrunAlanModel(
    urunAlanId: json["Alan_id"],
    alanAd: json["Alan_Adı"],
    aktifPasifMi: json["Aktif_pasif_mi"],
  );

  Map<String, dynamic> toJson() => {
    "Alan_id": urunAlanId,
    "Alan_Adı": alanAd,
    "Aktif_pasif_mi": aktifPasifMi,
  };
}
Future<List<UrunAlanModel>> urunAlanlari() async {
  final http.Response response = await http.get(
    Uri.parse("http://localhost:3000/api/getUrunAlanlari"),
  );
  var testNow = response.body;
  var newTestNow = jsonDecode(testNow);
  List<UrunAlanModel> testingList = (newTestNow[0] as List).map((testMap) => UrunAlanModel.fromJson(testMap)).toList();

  return testingList;
}
