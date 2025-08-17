// To parse this JSON data, do
//
//     final loginModel = loginModelFromMap(jsonString);

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:meta/meta.dart';
import 'dart:convert';

LoginModel loginModelFromMap(String str) => LoginModel.fromMap(json.decode(str));

String loginModelToMap(LoginModel data) => json.encode(data.toMap());

class LoginModel {
  final int id;
  final int departmanId;
  final String personelAdSoyad;
  final String departmanTipi;


  LoginModel({
    required this.id,
    required this.departmanId,
    required this.personelAdSoyad,
    required this.departmanTipi,
  });

  factory LoginModel.fromMap(Map<String, dynamic> json) => LoginModel(
    id: json["Id"],
    departmanId: json["DepartmanId"],
    personelAdSoyad: json["PersonelAdSoyad"],
    departmanTipi: json["DepartmanTipi"],
  );

  Map<String, dynamic> toMap() => {
    "Id": id,
    "DepartmanId": departmanId,
    "PersonelAdSoyad": personelAdSoyad,
    "DepartmanTipi": departmanTipi,
  };
}


Future<List<LoginModel>> LoginBilgisiniAl (username,password) async {
  final http.Response response = await http.post(
    //Uri.parse("https://127.0.0.1:8080/api/testing"),
    Uri.parse("http://localhost:3000/api/checkValidLogin"),
    headers: <String, String> {
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: jsonEncode(<String,String>{
      "username": username,
      "password": password
    }),
  );


  var testNow = response.body;
  var newTestNow = jsonDecode(testNow);
  List<LoginModel> testingList = (newTestNow[0] as List).map((testMap) => LoginModel.fromMap(testMap)).toList();
  //return LoginModel.fromMap(jsonDecode(response.body)as Map<String,dynamic>);
  //debugPrint(testingList.toString());

  return testingList;
}
