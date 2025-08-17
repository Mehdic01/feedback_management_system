import 'package:meta/meta.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
// To parse this JSON data, do
//
//     final gbYollaModel = gbYollaModelFromMap(jsonString);

import 'dart:convert';

GbYollaModel gbYollaModelFromMap(String str) => GbYollaModel.fromMap(json.decode(str));

String gbYollaModelToMap(GbYollaModel data) => json.encode(data.toMap());

class GbYollaModel {
  String? tur;
  bool? tipi;
  String? durum;
  DateTime? tarih;
  String? magazaPersonelIsim;
  bool? gonderen;

  int? magazaId;
  String? icerik;
  List<Attachment>? attachment;
  List<TipiDetayi>? tipiDetayi;
  String? modelNo;
  String? siparisNo;
  int? dptId;
  bool? modelGenel;

  GbYollaModel({
    this.tur,
    this.tipi,
    this.durum,
    this.tarih,
    this.magazaPersonelIsim,
    this.gonderen,
    this.magazaId,
    this.icerik,
    this.attachment,
    this.tipiDetayi,
    this.modelNo,
    this.siparisNo,
    this.dptId,
    this.modelGenel,
  });

  factory GbYollaModel.fromMap(Map<String, dynamic> json) => GbYollaModel(
    tur: json["Tur"],
    tipi: json["Tipi"],
    durum: json["Durum"],
    tarih: json["Tarih"],
    magazaPersonelIsim: json["Magaza_personel_isim"],
    gonderen: json["Gonderen"],
    magazaId: json["Magaza_id"],
    icerik: json["Icerik"],
    attachment: json["Attachment"] == null ? [] : List<Attachment>.from(json["Attachment"]!.map((x) => Attachment.fromMap(x))),
    tipiDetayi: json["TipiDetayi"] == null ? [] : List<TipiDetayi>.from(json["TipiDetayi"]!.map((x) => TipiDetayi.fromMap(x))),
    modelNo: json["Model_No"],
    siparisNo: json["Siparis_No"],
    dptId: json["Dpt_id"],
    modelGenel: json["ModelGenel"],
  );

  Map<String, dynamic> toMap() => {
    "Tur": tur,
    "Tipi": tipi,
    "Durum": durum,
    "Tarih": tarih!.toIso8601String(),
    "Magaza_personel_isim": magazaPersonelIsim,
    "Gonderen": gonderen,
    "Magaza_id": magazaId,
    "Icerik": icerik,
    "Attachment": attachment == null ? [] : List<dynamic>.from(attachment!.map((x) => x.toMap())),
    "TipiDetayi": tipiDetayi == null ? [] : List<dynamic>.from(tipiDetayi!.map((x) => x.toMap())),
    "Model_No": modelNo,
    "Siparis_No": siparisNo,
    "Dpt_id": dptId,
    "ModelGenel": modelGenel,
  };
}

class Attachment {
  String? name;
  String? string;

  Attachment({
    this.name,
    this.string,
  });

  factory Attachment.fromMap(Map<String, dynamic> json) => Attachment(
    name: json["name"],
    string: json["string"],
  );

  Map<String, dynamic> toMap() => {
    "name": name,
    "string": string,
  };
}

class TipiDetayi {
  String? problemTipi;

  TipiDetayi({
    this.problemTipi,
  });

  factory TipiDetayi.fromMap(Map<String, dynamic> json) => TipiDetayi(
    problemTipi: json["tipi"],
  );

  Map<String, dynamic> toMap() => {
    "tipi": problemTipi,
  };
}

Future<List<GbYollaModel>> gbYolla(GbYollaModel gB) async {
  try {
    var yollanacakGB = gB.toMap();
    print("Gönderilen veri: ${jsonEncode(yollanacakGB)}");

    final http.Response response = await http.post(
      Uri.parse("http://localhost:3000/api/postGeriBildirim"),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(yollanacakGB),
    );

    throw Exception('HTTP isteği başarısız: ${response.statusCode}');} catch (e) {
    print('Hata oluştu: $e');
  rethrow;
  }
}