import 'dart:convert';

import 'fbCevapYolla.dart';
import 'package:loginuicolors/magaza_personeli/fb_detayGoster_Model.dart';
import 'package:loginuicolors/attachment/pdfEkrani.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:file_picker/file_picker.dart';
import "package:loginuicolors/attachment/attachmentGoster.dart";
import 'package:loginuicolors/attachment/attachmentModel.dart';
import 'package:intl/intl.dart';
import 'package:loginuicolors/attachment/imageTest.dart';


class FbCevapolustur extends StatefulWidget {
  int GBid;
  FbCevapolustur({super.key, required this.GBid});

  @override
  State<FbCevapolustur> createState() => _FbCevapolusturState();
}

class _FbCevapolusturState extends State<FbCevapolustur> {
  List <String> selectedItem= [];
  List<FbDetayGor> abcList = [];
  List<FbTipiDetayi> herTipiDetayi = [];
  List<GeriBildirimAttachment> attach= [];
  List<AttachmentCevap> cevapAttach = [];

  String? cicerik;
  bool isLoading = true;

  final _formKey = GlobalKey<FormState>();
  FBCevapYolla cevapGB = FBCevapYolla();


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    //fetchData();
    fbGosterDetay(widget.GBid).then((variable) {
      debugPrint(variable[0].dptIsim);
      debugPrint("aaaaaaaaaaaaaaa");

      setState(() {
        abcList = variable;
        debugPrint(abcList[0].dptIsim);
        isLoading=false;

      });
    }).catchError((error){
      setState(() {
        isLoading=false;
      });
      debugPrint("Error: $error");
    });
    fbGosterTipiDetay(widget.GBid).then((variable) {
      //debugPrint(herTipiDetayi[0].dptIsim);
      setState(() {
        herTipiDetayi = variable;

      });
    }).catchError((error){
      debugPrint("error : $error");
    });
    geriBildirimAttachmentAl(widget.GBid).then((a) {
      //debugPrint(herTipiDetayi[0].dptIsim);

      setState(() {
        attach = a;

      });
    }).catchError((error){
      debugPrint("error : $error");
    });

  }
  Color getColor(Set<WidgetState> states) {
    const Set<WidgetState> interactiveStates = <WidgetState>{
      WidgetState.pressed,
      WidgetState.hovered,
      WidgetState.focused,
    };
    if (states.any(interactiveStates.contains)) {
      return Colors.blueAccent;
    }
    return Colors.blue;
  }



  Future<void> fetchData() async {
    try {
      var detay = await fbGosterDetay(widget.GBid);
      var tipiDetay = await fbGosterTipiDetay(widget.GBid);
      var attachmentList = await geriBildirimAttachmentAl(widget.GBid);

      setState(() {
        abcList = detay;
        herTipiDetayi = tipiDetay;
        attach=attachmentList;
        isLoading = false;
      });

      debugPrint("Detay fetched: ${detay.length}");
      if (detay.isNotEmpty) {
        debugPrint("First item: ${detay[0].toJson()}");
        debugPrint("First item: ${tipiDetay[0].toJson()}");
      }
    } catch (error) {
      setState(() {
        isLoading = false;
      });
      debugPrint("Error fetching data: $error");
    }
  }

  /*void attachGoster(){
    showDialog(context: context,
    builder: (BuildContext context){
      return AlertDialog(
        title: Text("Attachmentlar"),
        content: AttachmentGoster(GB_id: widget.GBid),
        actions: [
          TextButton(
              child: Text("Kapat"),
              onPressed: (){
                Navigator.of(context).pop();
              },
          ),
        ],
      );
    },
    );
  }*/

  @override
  Widget build(BuildContext context) {
    final Set<String> validValues = {
      "Kalıp",
      "Renk",
      "Fiyat",
      "Kumaş",
    };
    bool hasValidValue = herTipiDetayi.any((e) => validValues.contains(e.urunAlanAd ?? ''));
    if(isLoading){
      return Center(child: CircularProgressIndicator(),);
    }
    if (abcList.isEmpty){
      return Center(child: Text("no data"),);
    }
    //if (attach.isNotEmpty) AttachmentGoster(GB_id: widget.GBid);


    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent.shade200,
        toolbarHeight: 80,
        title: Text("GERİ BİLDİRİMİ CEVAPLA ",
            style: GoogleFonts.arya(
              fontWeight: FontWeight.w900,
              fontSize: 30,
            )
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back,
          ),
          onPressed: () {
            Navigator.of(context).popUntil((route) => route.settings.name=="");// daha dolacak navigate işlemi
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          // width: ((MediaQuery.of(context).size.width)/3)*2,
          //height: ((MediaQuery.of(context).size.height)/3)*2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFieldGeribildirim(textString: "Geri Bildirim Tarihi:", valueString: DateFormat('dd/MM/yyyy').format(DateTime.parse(abcList[0].tarih.toString()))),
              TextFieldGeribildirim(textString: "Geri Bildirim ID:", valueString: abcList[0].gbId.toString()),
              TextFieldGeribildirim(textString: "Geri Bildirimi Yapan Mağaza:", valueString: abcList[0].magazaId),
              TextFieldGeribildirim(textString: "Personel İsmi:", valueString: abcList[0].magazaPersonelIsim!,),
              TextFieldGeribildirim(textString: "Geri Bildirim Durumu:", valueString: abcList[0].durum),
              TextFieldGeribildirim(textString: "Geri Bildirimi Gönderen:", valueString: abcList[0].gonderen == 1 ? "Müşteri" : "Personel"),
              TextFieldGeribildirim(textString: "Geri Bildirim Türü:", valueString: abcList[0].tur),
              TextFieldGeribildirim(textString: "Geri Bildirim Tipi:", valueString: abcList[0].tipi== 1 ? "Ürün" : "Departman",),
              abcList[0].tipi == 1 ? TextFieldGeribildirim(textString: "Ürün Geri Bildirimin Tipi:", valueString: abcList[0].urunTipi == false ? "Genel" : "Model") : SizedBox(height: 1,),
              Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: Row(
                  children: [
                    Expanded(child: Text("Geri Bildirim Problemi:", style: TextStyle(fontSize: 20))),
                    Expanded(
                      child: Container(
                        width: 300,
                        child: Wrap(
                            spacing: 5.0,
                            children: returnAList(herTipiDetayi)
                        ),
                      ),
                    ),
                    Spacer(),
                  ],
                ),
              ),
              abcList[0].urunTipi == true ? TextFieldGeribildirim(textString: "Geri Bildirim Model No", valueString: abcList[0].modelNo) : SizedBox(height: 5,),
              if (hasValidValue)
                TextFieldGeribildirim(
                  textString: "Geri Bildirim Sipariş No:",
                  valueString: abcList.isNotEmpty ? abcList[0].siparisNo.toString() ?? '' : '',
                )
              else
                SizedBox(height: 5),
              TextFieldGeribildirim(textString: "Geri Bildirim İçeriği:", valueString: abcList[0].icerik),
              if (attach.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10.0),
                  child: Row(
                    children: [
                      Expanded(child: Text("Geri Bildirime ait attachment'lar:", style: TextStyle(fontSize: 20))),
                      Expanded(
                        child: Container(
                          width: 300,
                          child: Wrap(
                              spacing: 5.0,
                              children: returnAttach(attach)
                          ),
                        ),
                      ),
                      Spacer(),
                    ],
                  ),
                ),

              SizedBox(height: 8.0),
              /*SizedBox(
                  width: 400,
                  height: 100,
                  child: Form(
                    key: _formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: Container(
                      child: TextFormField(
                          expands: false,
                          maxLines: 10,
                          maxLength: 500,
                          validator    : (value){
                            if (value== null || value.isEmpty ){
                              return "Boş bırakmayınız";
                            }
                            return null;
                          },
                          onChanged: (value){
                            setState(() {
                              cicerik=value;
                              cevapGB.cIcerik=cicerik;

                            });
                          },
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            hintText: "Geri bildirime ait cevabınızı buraya yazınız.",
                            errorBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    width: 1, color: Colors.red),
                                borderRadius: BorderRadius.circular(10)),

                            icon: IconButton.filled(
                                color: Colors.blueAccent,
                                onPressed: () async {
                                  var result;
                                  result = await FilePicker.platform.pickFiles(allowMultiple: true);
                                  if (result == null) {
                                    print("No file selected");
                                  } else {
                                    setState(() {});
                                    for (var element in result!.files) {
                                      String vbase= base64Encode(element.bytes);
                                      debugPrint(element.name);
                                      AttachmentCevap cevapatt = AttachmentCevap(Dosya_adi: element.name, Dosya: vbase);
                                     AttachmentCevap encodedJson = cevapatt;
                                      cevapAttach.add(encodedJson);
                                      cevapGB.cattach= cevapAttach;
                                    }
                                  }
                                },
                                icon: const Icon(Icons.attach_file,
                                  color: Colors.white,)
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),*/
              SizedBox(
                width: 400,
                height: 100,
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child:  Container(
                    child: TextFormField(
                      expands: false,
                      maxLines: 10,
                      maxLength: 500,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Boş bırakmayınız";
                        }
                        return null;
                      },
                      onChanged: (value) {
                        setState(() {
                          cicerik = value;
                          cevapGB.cIcerik = cicerik;
                        });
                      },
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Geri bildirime ait cevabınızı buraya yazınız.",
                        errorBorder: OutlineInputBorder(
                          borderSide: const BorderSide(width: 1, color: Colors.red),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        icon: IconButton.filled(
                          color: Colors.blueAccent,
                          onPressed: () async {
                            var result = await FilePicker.platform.pickFiles(allowMultiple: true);
                            if (result == null) {
                              print("No file selected");
                            } else {
                              setState(() {
                                for (var element in result.files) {
                                  String vbase = base64Encode(element.bytes!);
                                  debugPrint(element.name);
                                  AttachmentCevap cevapatt = AttachmentCevap(Dosya_adi: element.name, Dosya: vbase);
                                  cevapAttach.add(cevapatt);
                                  cevapGB.cattach = cevapAttach;
                                }
                              });
                            }
                          },
                          icon: const Icon(Icons.attach_file, color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10.0),
              if (cevapAttach.isNotEmpty)
                Container(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: cevapAttach.asMap().entries.map((entry) {
                        int index = entry.key;
                        AttachmentCevap attachment = entry.value;

                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4.0),
                          child: Row(
                            children: [
                              Expanded(
                                child: Chip(
                                  label: Text(attachment.Dosya_adi!, style: TextStyle(color: Colors.black)),
                                  backgroundColor: Colors.white,
                                  shape: StadiumBorder(side: BorderSide(color: Colors.black)),
                                ),
                              ),
                              IconButton(
                                icon: Icon(Icons.clear, color: Colors.red),
                                onPressed: () {
                                  setState(() {
                                    cevapAttach.removeAt(index);
                                  });
                                },
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: Row(
                  children: [
                    Expanded(child: _buildgeribildirimCevap()),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _buildgeribildirimCevap() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        ElevatedButton(
          style: ButtonStyle(
              backgroundColor: WidgetStateColor.resolveWith(getColor),
              shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
              )
          ),
          onPressed: () {
            setState(() {
              cicerik=null;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Geri bildirim cevabınız silindi")),
            );
          },
          child: Text(
            "Sil",
            style: GoogleFonts.cabin(
              fontSize: 16,
              fontWeight: FontWeight.w200,
              color: Colors.black,
            ),
          ),
        ),
        SizedBox(width: 16.0),
        ElevatedButton(
          style: ButtonStyle(
              backgroundColor: WidgetStateColor.resolveWith(getColor),
              shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
              )
          ),
          onPressed: () {
            if (_validateAllForms()) {
              showDialog(context: context, builder: (BuildContext context) {
                return AlertDialog(
                  title: Text("Emin misiniz?"),
                  content: Text(
                      "Bu geri bildirimi göndermek istediğinizden emin misiniz?"),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: Text("Taslak olarak Kaydet"), // daha bir şeye basmıyot
                    ),
                    TextButton(
                      onPressed: () {
                        DateTime selectedDate = DateTime.now();
                        DateTime now = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                        cevapGB.cTarih=now;
                        cevapGB.dptGorevlisiId=2;
                        cevapGB.gbId=41;
                        gbCevapYolla(cevapGB);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Geri bildiriminiz gönderildi")),
                        );

                        Navigator.of(context).pop();
                      },
                      child: Text("Gönder"),
                    ),
                  ],
                );
              });
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Lütfen tüm alanları doldurun")),
              );
            }
          },
          child: Text(
            "Gönder",
            style: GoogleFonts.cabin(
              fontSize: 16,
              fontWeight: FontWeight.w200,
              color: Colors.black,
            ),
          ),
        ),
      ],
    );
  }

  bool _validateAllForms() {
    if (_formKey.currentState == null || !_formKey.currentState!.validate()) {
      return false;
    }
    return true;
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
            Expanded(child: Text(widget.textString, style: TextStyle(fontSize: 20),)),
            Expanded(
              child: TextField(
                controller: TextEditingController(text: widget.valueString),
                readOnly: true,
                expands: false,
                minLines: 1,
                maxLines: null,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  disabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.black)),
                  labelStyle: TextStyle(color: Colors.black),

                ),
              ),
            ),
            Spacer(),
          ]),
    );
  }



}

herTipiDetayiAc (List<FbTipiDetayi> herTipiDetayi) {
  var selectedItem;
  return Container(
    width: 300,
    child: Wrap(
      spacing: 5.0,
      children:herTipiDetayi
          .map(
            (e) => Padding(
          padding: const EdgeInsets.only(top: 20),
          child: FilterChip(
            onSelected: null,
            label: Text(e.dptIsim!),
            selected: selectedItem.contains(e),
          ),
        ),
      ).toList(),
    ),
  );
}

returnAList (List<FbTipiDetayi>herTipiDetayi) {
  if (herTipiDetayi[0].departmanAlanId == 0) {
    return herTipiDetayi
        .map(
          (e) =>
          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: FilterChip(
              shape: StadiumBorder(side: BorderSide(color: Colors.black)),
              onSelected: (bool selected) {},
              selectedColor: Colors.white,
              backgroundColor: Colors.white,
              label: Text(e.urunAlanAd!, style: TextStyle(color: Colors.black),),
              labelStyle: TextStyle(color: Colors.black),
              selected: false,
            ),
          ),
    )
        .toList();
  }
  else {

    return herTipiDetayi
        .map(
          (e) => Padding(
        padding: const EdgeInsets.only(top: 20),
        child: FilterChip(
          shape: StadiumBorder(side: BorderSide(color: Colors.black)),
          onSelected: (bool selected) {},
          selectedColor: Colors.white,
          backgroundColor: Colors.white,
          label: Text(e.dptIsim!, style: TextStyle(color: Colors.black),),
          labelStyle: TextStyle(color: Colors.black),
          selected: false,
        ),
      ),
    ).toList();
  }
}

returnAttach(List<GeriBildirimAttachment> attach) {
  if (attach.isEmpty) {
    return [Container(width:5, height: 5,)];
  }

  return attach.map((e) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: InkWell(
        onTap: () {
          if (e.dosyaAdi != null) {
            if (e.dosyaAdi!.contains(".jpg") || e.dosyaAdi!.contains(".png")) {
              openImageViewer(e.dosya!);
            } else if (e.dosyaAdi!.contains(".pdf")) {
              openPDFViewer(e.dosya!);
            } else {
            }
          }
        },
        child: Chip(
          shape: StadiumBorder(side: BorderSide(color: Colors.black)),
          label: Text(e.dosyaAdi!, style: TextStyle(color: Colors.black)),
          backgroundColor: Colors.white,
        ),
      ),
    );
  }).toList();
}