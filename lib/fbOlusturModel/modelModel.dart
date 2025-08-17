import 'package:meta/meta.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ModelModel {
  final int modelKodu;
  final String modelAdi;

  ModelModel({
    required this.modelKodu,
    required this.modelAdi,
  });

  factory ModelModel.fromRawJson(String str) =>
      ModelModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ModelModel.fromJson(Map<String, dynamic> json) =>
      ModelModel(
        modelKodu: json["ModelKodu"],
        modelAdi: json["ModelAdi"],
      );

  Map<String, dynamic> toJson() =>
      {
        "ModelKodu": modelKodu,
        "ModelAdi": modelAdi,
      };
}
  Future<List<ModelModel>> modelAdlari() async{

    final http.Response response  = await http.get(
        Uri.parse("http://localhost:3000/api/getModeller"),

    );

    var testNow = response.body;
    var newTestNow = jsonDecode(testNow);
    List<ModelModel> testingList = (newTestNow[0] as List).map((testMap) => ModelModel.fromJson(testMap)).toList();

    return testingList;

  }



