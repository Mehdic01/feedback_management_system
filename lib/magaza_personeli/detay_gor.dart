
import 'package:flutter/material.dart';
import 'package:loginuicolors/magaza_personeli/fb_detayGoster_Model.dart';

class DetayGoster extends StatefulWidget {
  int GBid;
  DetayGoster({super.key, required this.GBid});

  @override
  State<DetayGoster> createState() => _DetayGosterState();
}

class _DetayGosterState extends State<DetayGoster> {
  List<FbDetayGor> abcList = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fbGosterDetay(widget.GBid).then((variable) {
      abcList = variable;
      debugPrint(abcList[0].magazaId.toString());
      setState(() {

      });
    });
  }
  @override
  Widget build(BuildContext context) {
    return
      Container(
        width: ((MediaQuery.of(context).size.width)/3)*2,
        height: ((MediaQuery.of(context).size.height)/3)*2,
        child: ListView(
          padding: EdgeInsets.only(top:20),
          children: [TextFieldGeribildirim(textString: "Personel İsmi", valueString: abcList[0].magazaPersonelIsim!,),

            TextFieldGeribildirim(textString: "Geri Bildirim Tipi", valueString: abcList[0].tipi==1 ? "Ürün" : "Departman",),
            TextFieldGeribildirim(textString: "Geri Bildirim Durumu", valueString: abcList[0].durum),
            TextFieldGeribildirim(textString: "Geri Bildirim ID", valueString: abcList[0].gbId.toString()),
            TextFieldGeribildirim(textString: "Geri Bildirimi Gönderen", valueString: abcList[0].gonderen == 1 ? "Müşteri" : "Personel"),
            TextFieldGeribildirim(textString: "Geri Bildirim Tarihi", valueString: abcList[0].tarih.toString()),
            TextFieldGeribildirim(textString: "Geri Bildirim Türü", valueString: abcList[0].tur),
            TextFieldGeribildirim(textString: "Geri Bildirim İçeriği", valueString: abcList[0].icerik),],




        ),
      );


  }
}

class TextFieldGeribildirim extends StatefulWidget {
  dynamic valueString;
  String textString;
  TextFieldGeribildirim({super.key, required this.textString, required this.valueString});

  @override
  State<TextFieldGeribildirim> createState() => _DropdownGeribildirimState();
}

class _DropdownGeribildirimState extends State<TextFieldGeribildirim> {
  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Row(
          children: [
            Expanded(child: Text(widget.textString, style: TextStyle(fontSize: 24),)),

            Expanded(
              child: TextField(
                controller: TextEditingController(text: widget.valueString),
                readOnly: true,
                expands: false,
                minLines: 1,
                maxLines: null,
                //keyboardType: TextInputType.multiline,
                //style: TextStyle(color: Colors.black),
                //obscureText: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  disabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.black)),

                  labelStyle: TextStyle(color: Colors.black),

                ),
              ),
            ),
          ]),
    );
  }
}
