import 'package:meta/meta.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
//import 'modelModel.dart';

class SiparisModel {
  final String siparisNo;


  SiparisModel({
    required this.siparisNo,

  });

  factory SiparisModel.fromRawJson(String str) => SiparisModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SiparisModel.fromJson(Map<String, dynamic> json) => SiparisModel(
    siparisNo: json["SiparisNo"],

  );

  Map<String, dynamic> toJson() => {
    "SiparisNo": siparisNo,

  };
}

Future<List<SiparisModel>> siparisAdlari(String? modelAdi) async {

  final http.Response response = await http.post(
    Uri.parse("http://localhost:3000/api/getSiparisNo"),
    headers: <String, String> {
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: jsonEncode(<String,dynamic>{
      "modelAdi": modelAdi,
    }),

  );
  var testNow = response.body;
  var newTestNow = jsonDecode(testNow);
  List<SiparisModel> testingList = (newTestNow[0] as List).map((testMap) => SiparisModel.fromJson(testMap)).toList();

  return testingList;
}
