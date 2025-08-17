import 'package:meta/meta.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;


class DptAlanModel {
  final int dptAlanId;
  final String dptIsim;
  final bool pasifAktifMi;

  DptAlanModel({
    required this.dptAlanId,
    required this.dptIsim,
    required this.pasifAktifMi,
  });

  factory DptAlanModel.fromRawJson(String str) => DptAlanModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DptAlanModel.fromJson(Map<String, dynamic> json) => DptAlanModel(
    dptAlanId: json["Dpt_id"],
    dptIsim: json["Dpt_isim"],
    pasifAktifMi: json["Pasif_aktif_mi"],
  );

  Map<String, dynamic> toJson() => {
    "Dpt_id": dptAlanId,
    "Dpt_isim": dptIsim,
    "Pasif_aktif_mi": pasifAktifMi,
  };
}
Future<List<DptAlanModel>> dptAlanlari() async{

  final http.Response response  = await http.get(
    Uri.parse("http://localhost:3000/api/getDepartmanAlanlari"),

  );

  var testNow = response.body;
  var newTestNow = jsonDecode(testNow);
  List<DptAlanModel> testingList = (newTestNow[0] as List).map((testMap) => DptAlanModel.fromJson(testMap)).toList();

  return testingList;

}