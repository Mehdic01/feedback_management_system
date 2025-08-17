// To parse this JSON data, do
//
//     final geriBildirimAttachment = geriBildirimAttachmentFromJson(jsonString);

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';

GeriBildirimAttachment geriBildirimAttachmentFromJson(String str) => GeriBildirimAttachment.fromJson(json.decode(str));

String geriBildirimAttachmentToJson(GeriBildirimAttachment data) => json.encode(data.toJson());

class GeriBildirimAttachment {
  final String? dosyaAdi;
  final String? dosya;

  GeriBildirimAttachment({
    this.dosyaAdi,
    this.dosya,
  });

  factory GeriBildirimAttachment.fromJson(Map<String, dynamic> json) => GeriBildirimAttachment(
    dosyaAdi: json["DosyaAdi"],
    dosya: json["Dosya"],
  );

  Map<String, dynamic> toJson() => {
    "DosyaAdi": dosyaAdi,
    "Dosya": dosya,
  };
}

Future<List<GeriBildirimAttachment>> geriBildirimAttachmentAl (gbID) async {
  final http.Response response = await http.post(
    //Uri.parse("https://127.0.0.1:8080/api/testing"),
    Uri.parse("http://localhost:3000/api/geriBildirimAttachmentGoster"),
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

  List<GeriBildirimAttachment> testingList = (newTestNow[0] as List).map((testMap) =>
      GeriBildirimAttachment.fromJson(testMap)).toList();



  debugPrint("list initialised");

  return testingList;
}