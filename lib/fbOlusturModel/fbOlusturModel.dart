import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'dart:convert';
import 'personelModel.dart';




class gbBildirenSinif{
   static List<String> _gbBildiren(){
       return ["Personel", "Müşteri" ];
   }
   static List<DropdownMenuItem<String>> gbBildirenUnvan(){
      return _gbBildiren().map((e) => DropdownMenuItem(child: Text(e), value: e,),).toList();

   }
 }

class gbTuru{
  static List<String> _gbTur(){
    return ["Olumlu", "Olumsuz", "Öneri" ];
  }
  static List<DropdownMenuItem<String>> gbTurleri(){
    return _gbTur().map((e) => DropdownMenuItem(child: Text(e), value: e,),).toList();

  }
}

class gbTipi{
  static List<String> _gbTip(){
    return ["Ürün", "Departman" ];
  }
  static List<DropdownMenuItem<String>> gbTipleri(){
    return _gbTip().map((e) => DropdownMenuItem(child: Text(e), value: e,),).toList();

  }
}

class urunGbNedeni{
  static List<String> _urunGbNeden(){
    return ["Model", "Genel" ];
  }
  static List<DropdownMenuItem<String>> urunGbNedenleri(){
    return _urunGbNeden().map((e) => DropdownMenuItem(child: Text(e), value: e,),).toList();

  }
}


