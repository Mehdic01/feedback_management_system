// To parse this JSON data, do
//
//     final postGeriBildirimModel = postGeriBildirimModelFromJson(jsonString);

/*import 'dart:convert';

PostGeriBildirimModel postGeriBildirimModelFromJson(String str) => PostGeriBildirimModel.fromJson(json.decode(str));

String postGeriBildirimModelToJson(PostGeriBildirimModel data) => json.encode(data.toJson());

class PostGeriBildirimModel {
  String? tur;
  String? tarih;
  String? durum;
  String? icerik;
  String? magazaPersonelIsim;
  int? magazaPerId;
  List<dynamic>? attachment;
  int? tipi;
  String? modelNo;
  String? siparisNo;
  int? dptId;
  String? tipiDetayi;
  int? modelGenel;
  int? gonderen;
  String? magazaId;

  PostGeriBildirimModel({
    this.tur,
    this.tarih,
    this.durum,
    this.icerik,
    this.magazaPersonelIsim,
    this.magazaPerId,
    this.attachment,
    this.tipi,
    this.modelNo,
    this.siparisNo,
    this.dptId,
    this.tipiDetayi,
    this.modelGenel,
    this.gonderen,
    this.magazaId,
  });

  factory PostGeriBildirimModel.fromJson(Map<String, dynamic> json) => PostGeriBildirimModel(
    tur: json["Tur"],
    tarih: json["Tarih"],
    durum: json["Durum"],
    icerik: json["Icerik"],
    magazaPersonelIsim: json["Magaza_personel_isim"],
    magazaPerId: json["Magaza_per_id"],
    attachment: json["Attachment"] == null ? [] : List<dynamic>.from(json["Attachment"]!.map((x) => x)),
    tipi: json["Tipi"],
    modelNo: json["Model_No"],
    siparisNo: json["Siparis_No"],
    dptId: json["Dpt_id"],
    tipiDetayi: json["TipiDetayi"],
    modelGenel: json["ModelGenel"],
    gonderen: json["Gonderen"],
    magazaId: json["Magaza_id"],
  );

  Map<String, dynamic> toJson() => {
    "Tur": tur,
    "Tarih": tarih,
    "Durum": durum,
    "Icerik": icerik,
    "Magaza_personel_isim": magazaPersonelIsim,
    "Magaza_per_id": magazaPerId,
    "Attachment": attachment == null ? [] : List<dynamic>.from(attachment!.map((x) => x)),
    "Tipi": tipi,
    "Model_No": modelNo,
    "Siparis_No": siparisNo,
    "Dpt_id": dptId,
    "TipiDetayi": tipiDetayi,
    "ModelGenel": modelGenel,
    "Gonderen": gonderen,
    "Magaza_id": magazaId,
  };
}*/
