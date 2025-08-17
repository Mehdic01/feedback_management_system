import 'package:meta/meta.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:syncfusion_flutter_charts/charts.dart';

class FBCevapYolla {
  int? gbId;
  int? dptGorevlisiId;
  String? cIcerik;
  DateTime? cTarih;
  List<AttachmentCevap>? cattach;


  FBCevapYolla({
    this.gbId,
    this.dptGorevlisiId,
    this.cIcerik,
    this.cTarih,
    this.cattach,

  });

  factory FBCevapYolla.fromJson(String str) => FBCevapYolla.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory FBCevapYolla.fromMap(Map<String, dynamic> json) => FBCevapYolla(
    gbId: json["GB_id"],
    dptGorevlisiId: json["Dpt_gorevlisi_id"],
    cIcerik: json["C_icerik"],
    cTarih: json["C_tarih"],
    cattach: json["Attachment"] == null ? [] : List<AttachmentCevap>.from(json["Attachment"]!.map((x) => AttachmentCevap.fromMap(x))),
  );

  Map<String, dynamic> toMap() => {
    "GB_id": gbId,
    "Dpt_gorevlisi_id": dptGorevlisiId,
    "C_icerik": cIcerik,
    "C_tarih": cTarih!.toIso8601String(),
    "Attachment": cattach == null ? [] : List<dynamic>.from(cattach!.map((x) => x.toMap())),

  };
}
class AttachmentCevap {
  String? Dosya_adi;
  String? Dosya;

  AttachmentCevap({
    required this.Dosya_adi,
    required this.Dosya,
  });

  factory AttachmentCevap.fromMap(Map<String, dynamic> json) => AttachmentCevap(
    Dosya_adi: json["Dosya_adi"],
    Dosya: json["Dosya"],
  );

  Map<String, dynamic> toMap() => {
    "Dosya_adi": Dosya_adi,
    "Dosya": Dosya,
  };
}
Future<List<FBCevapYolla>> gbCevapYolla(FBCevapYolla gB) async {
  try {
    var yollanacakCevapGB = gB.toMap();
    print("Gönderilen veri: ${jsonEncode(yollanacakCevapGB)}");

    final http.Response response = await http.post(
      Uri.parse("http://localhost:3000/api/postGeriBildirimCevabi"),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(yollanacakCevapGB),
    );

    throw Exception('HTTP isteği başarısız: ${response.statusCode}');} catch (e) {
    print('Hata oluştu: $e');
    rethrow;
  }
}

