//import 'package:fb_sistemi/dptAlanModel.dart';
import 'dart:convert';

import '/fbOlusturModel/fbOlusturModel.dart';
import '/fbOlusturModel/siparisModel.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'personelModel.dart';
import 'modelModel.dart';
import 'urunAlanModel.dart';
import 'siparisModel.dart';
import 'dptAlanModel.dart';
import 'package:file_picker/file_picker.dart';
import '/fbOlusturModel/fbYollaModel.dart';


class Fbolustur extends StatefulWidget {

  fbOlusturState createState() => fbOlusturState(); }

class fbOlusturState extends State<Fbolustur> {
  String? secilenKisi ;
  String? secilenBildirenKisi ;
  String? secilenTur ;
  String? secilenTip ;
  String? secilenNeden ;
  String? secilenModelNo ;
  String? secilenUrunProblemi;
  String? secilenDepartmanProblemi ;
  String? secilenSiparisNo;
  List<PersonelModel> personeller = [];
  List<ModelModel>  modeller=[] ;
  List <SiparisModel> siparisler = [];
  List <UrunAlanModel> urunProblemler =[];
  List <DptAlanModel> dptProblemler =[];
  List <GbYollaModel> geriBildirim = [];
  List <Attachment>attachment = [];
  List <TipiDetayi> secilen_problem= [];
  List <String> selectedItem= [];
  List <String> urunProblemlerString=[];
  List <String> dptProblemlerString=[];


  bool? gonderen;
  bool? tipi;
  bool? modelGenel;
  String? icerik;
  int magaza_id=1;

  String durum = "taslak";
  int dpt_id = 1;

  final _formKey = GlobalKey<FormState>();
  final _formKey1 = GlobalKey<FormState>();
  final _formKey2 = GlobalKey<FormState>();
  final _formKey3 = GlobalKey<FormState>();
  final _formKey4 = GlobalKey<FormState>();
  final _formKey5 = GlobalKey<FormState>();
  final _formKey6 = GlobalKey<FormState>();
  final _formKey7 = GlobalKey<FormState>();

  GbYollaModel geriB = GbYollaModel();

  void removeItemByLabel(String label) {
    // Find the item with the given label
    final itemToRemoveList = secilen_problem.where(
          (item) => item.problemTipi == label,
    ).toList();

    if (itemToRemoveList.isNotEmpty) {
      setState(() {
        secilen_problem.remove(itemToRemoveList.first);
      });
    }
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

  @override
  initState() {
    super.initState();
    getGonderen(27).then((degisken){
      setState(() {
        personeller=degisken;
      });
    });
    modelAdlari().then((degisken){
      setState(() {
        modeller=degisken;
      });
    });

    urunAlanlari().then((degisken){
      setState((){
        urunProblemler = degisken;
        var length = urunProblemler.length;
        for (int i = 0; i < length; i++) {
          if(urunProblemler[i].aktifPasifMi == true) {
            urunProblemlerString.add(urunProblemler[i].alanAd);
          }
        }
      });
    });
    dptAlanlari().then((degisken){
      setState(() {
        dptProblemler=degisken;
        var length = dptProblemler.length;
        for (int i = 0; i < length; i++) {
          if(dptProblemler[i].pasifAktifMi == true) {
            dptProblemlerString.add(dptProblemler[i].dptIsim);
          }
        }
      });
    });
  }


  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent.shade200,
        toolbarHeight: 80,
        title: Text(" GERİ BİLDİRİM OLUŞTUR ",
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 4.0),
              Row(
                children:[
                  Expanded(
                    child: Text("İzmir hiltown1",
                      style: GoogleFonts.cabin(
                        fontSize: 22,
                        fontWeight: FontWeight.w200,
                      ),
                    ),
                  ),
                  Spacer()
                ],
              ),
              SizedBox(height: 12.0),
              Row(

                children:[
                  Expanded(
                    child: Text("Geri bildirimi gönderen kişi: ",
                      style: GoogleFonts.cabin(
                        fontSize: 22,
                        fontWeight: FontWeight.w200,

                      ),
                    ),
                  ),

                  Expanded(child: _buildgonderen()),
                  Spacer()
                ],
              ),
              SizedBox(height: 8.0),
              Row(
                children: [
                  Expanded(
                    child: Text("Geri bildirimi bildiren: ",
                      style: GoogleFonts.cabin(
                        fontSize: 22,
                        fontWeight: FontWeight.w200,
                      ),),
                  ),

                  Expanded(child: _buildBildiren()),
                  Spacer()
                ],

              ),
              SizedBox(height: 8.0),

              Row(
                children: [
                  Expanded(
                    child: Text("Geri bildirimin türü: ",
                      style: GoogleFonts.cabin(
                        fontSize: 22,
                        fontWeight: FontWeight.w200,
                      ),),
                  ),

                  Expanded(child: _buildTur()),
                  Spacer()
                ],
              ),
              SizedBox(height: 8.0),

              Row(
                children: [
                  Expanded(
                    child: Text("Geri bildirimin tipi: ",
                      style: GoogleFonts.cabin(
                        fontSize: 22,
                        fontWeight: FontWeight.w200,
                      ),),
                  ),

                  Expanded(child: _buildTip()),
                  Spacer()
                ],
              ),

              SizedBox(height: 8.0),

              if (secilenTip=="Departman")
              // SizedBox(height: 4.0),
                Row(
                  children: [
                    Expanded(
                      child: Text("Probleminizi seçiniz: ",
                        style: GoogleFonts.cabin(
                          fontSize: 22,
                          fontWeight: FontWeight.w200,
                        ),),
                    ),

                    Expanded(child: _buildDepartmanProblemi()),
                    Spacer()
                  ],
                ),
              //SizedBox(height: 8.0),

              if (secilenTip =="Ürün")
              // SizedBox(height: 4.0),
                Row(
                  children: [
                    Expanded(
                      child: Text("Ürün ile ilgili geri bildirimin nedeni: ",
                        style: GoogleFonts.cabin(
                          fontSize: 22,
                          fontWeight: FontWeight.w200,
                        ),),
                    ),
                    Expanded(child: _buildUrunGbNedeni()),
                    Spacer()
                  ],
                ),
              SizedBox(height: 8.0),
              if (secilenNeden == "Model" && secilenTip=="Ürün")
              // SizedBox(height: 4.0),
                Row(
                  children: [
                    Expanded(
                      child: Text("Ürünün model numarasını giriniz: ",
                        style: GoogleFonts.cabin(
                          fontSize: 22,
                          fontWeight: FontWeight.w200,
                        ),),
                    ),

                    Expanded(child: _buildModelNo()),
                    Spacer()
                  ],
                ),
              SizedBox(height: 8.0),
              if (secilenTip=="Ürün")
                Row(
                  children: [
                    Expanded(
                      child: Text("Ürün ile ilgili probleminizi seçiniz:  ",
                        style: GoogleFonts.cabin(
                          fontSize: 22,
                          fontWeight: FontWeight.w200,
                        ),),
                    ),

                    Expanded(child: _buildUrunProblemi()),
                    Spacer()
                  ],
                ),
              SizedBox(height: 8.0),
              if (secilenNeden == "Model" && secilenTip=="Ürün" )
                if(selectedItem.any((item) => ["Kalıp", "Kalite",
                  "Renk", "Kumaş"].contains(item)))
                  Row(
                    children: [
                      Expanded(
                        child: Text("Ürünün sipariş numarasını seçiniz: ",
                          style: GoogleFonts.cabin(
                            fontSize: 22,
                            fontWeight: FontWeight.w200,
                          ),),
                      ),
                      Expanded(child: _buildSiparisNo()),
                      Spacer()
                    ],
                  ),
              SizedBox(height: 8.0),
              SizedBox(
                width: 400,
                height: 100,
                child: Form(
                  key: _formKey7,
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
                          icerik= value;
                          geriB.icerik=icerik;
                        });
                      },
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Geri bildiriminize ait detayları buraya yazınız.",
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
                                  Attachment abc = Attachment(name: element.Dosya_adi, string: vbase);
                                  Attachment encodedJson = abc;
                                  geriB.attachment=attachment;
                                  // debugPrint(encodedJson);
                                  attachment.add(encodedJson);
                                  // print('AAAAAAAAA:'+attachment.toString());
                                  // sendHttpPostForImage(vbase, element.name);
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
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Flexible(child: _buildgeribildirim()),
                ],
              )
            ],
          ),

        ),


      ),
    );
  }

  _buildgonderen() {
    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Container(
        width: 190,
        // height: 80,
        child: DropdownButtonFormField<String>(
          dropdownColor: Colors.white,
          focusColor: Colors.white,
          decoration: InputDecoration(
            border:OutlineInputBorder(),
            errorBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                    width: 1, color: Colors.red),
                borderRadius: BorderRadius.circular(10)),
          ),
          validator: (value){
            if (value== null || value.isEmpty ){
              return "Boş bırakmayınız";
            }
            return null;
          },
          hint: Text("Adınızı seçiniz"),
          items: personeller.map<DropdownMenuItem<String>>((PersonelModel value) {
            return DropdownMenuItem<String>(
              value: value.personelAdSoyad,
              child: Text(value.personelAdSoyad),
            );
          }).toList(),// burası personeller listesini döndürecek
          onChanged: (value){
            setState(() {
              secilenKisi = value;
              geriB.magazaPersonelIsim=secilenKisi;
            });
          },
          value: secilenKisi,
        ),
      ),

    );
  }

  _buildBildiren(){
    return Form(
      key: _formKey1,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Container(
        width: 190,
        //  height: 80,
        child: DropdownButtonFormField<String>(
          dropdownColor: Colors.white,
          focusColor: Colors.white,
          decoration: InputDecoration(
            border:OutlineInputBorder(),
            errorBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                    width: 1, color: Colors.red),
                borderRadius: BorderRadius.circular(10)),
          ),
          validator: (value){
            if (value== null || value.isEmpty ){
              return "Boş bırakmayınız";
            }
            return null;
          },
          hint: Text("Seçiniz"),
          items: gbBildirenSinif.gbBildirenUnvan(),
          onChanged: (b) {
            setState(() {
              secilenBildirenKisi = b;
              if (secilenBildirenKisi == "Müşteri"){
                gonderen = true;
              }else {
                gonderen= false;
              }
              geriB.gonderen=gonderen;
            });
          },
          value: secilenBildirenKisi,
        ),
      ),
    );
  }

  _buildTur(){
    return Form(
      key: _formKey2,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Container(
        width: 190,
        // height: 70,
        child: DropdownButtonFormField<String>(

          dropdownColor: Colors.white,
          focusColor: Colors.white,
          decoration: InputDecoration(
            border:OutlineInputBorder(),
            errorBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                    width: 1, color: Colors.red),
                borderRadius: BorderRadius.circular(10)),
          ),
          validator: (value){
            if (value== null || value.isEmpty ){
              return "Boş bırakmayınız";
            }
            return null;
          },
          hint: Text("Seçiniz"),
          items: gbTuru.gbTurleri(),
          onChanged: (c) {
            setState(() {
              secilenTur = c;
              geriB.tur=secilenTur;
            });
          },
          value: secilenTur,
        ),

      ),
    );
  }

  _buildTip(){
    return Form(
      key: _formKey3,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Container(
        width: 190,
        //  height: 80,
        child: DropdownButtonFormField<String>(
          dropdownColor: Colors.white,
          focusColor: Colors.white,
          decoration: InputDecoration(
            border:OutlineInputBorder(),
            errorBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                    width: 1, color: Colors.red),
                borderRadius: BorderRadius.circular(10)),
          ),
          validator: (value){
            if (value== null || value.isEmpty ){
              return "Boş bırakmayınız";
            }
            return null;
          },
          hint: Text("Seçiniz"),
          items: gbTipi.gbTipleri(),
          onChanged: (d) {
            selectedItem.clear();
            secilen_problem.clear();
            setState(() {
              secilenTip = d;

              if (secilenTip == "Ürün"){
                tipi = true;
              }else {
                tipi= false;
              }
              geriB.tipi=tipi;
            });
          },
          value: secilenTip,
        ),
      ),
    );
  }

  _buildUrunGbNedeni(){
    return Form(
      key: _formKey4,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Container(
        width: 190,
        //   height: 80,
        child: DropdownButtonFormField<String>(
          dropdownColor: Colors.white,
          focusColor: Colors.white,
          decoration: InputDecoration(
            border:OutlineInputBorder(),
            errorBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                    width: 1, color: Colors.red),
                borderRadius: BorderRadius.circular(10)),
          ),
          validator: (value){
            if (value== null || value.isEmpty ){
              return "Boş bırakmayınız";
            }
            return null;
          },
          hint: Text("Seçiniz"),
          items: urunGbNedeni.urunGbNedenleri(),
          onChanged: (e) {
            setState(() {
              secilenNeden = e;
              if (secilenNeden == "Model"){
                modelGenel = true;
              }else {
                modelGenel= false;
              }
              geriB.modelGenel=modelGenel;
            });
          },
          value: secilenNeden,
        ),
      ),
    );
  }

  _buildModelNo(){
    return Form(
      key: _formKey5,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Container(
        width: 190,
        //  height: 80,
        child: DropdownButtonFormField<String>(
          dropdownColor: Colors.white,
          focusColor: Colors.white,
          decoration: InputDecoration(
            border:OutlineInputBorder(),
            errorBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                    width: 1, color: Colors.red),
                borderRadius: BorderRadius.circular(10)),
          ),
          validator: (value){
            if (value== null || value.isEmpty ){
              return "Boş bırakmayınız";
            }
            return null;
          },
          hint: Text("Seçiniz"),
          items: modeller.map<DropdownMenuItem<String>>((ModelModel value) {
            return DropdownMenuItem<String>(
              value: value.modelAdi,
              child: Text(value.modelAdi),
            );
          }).toList(),
          onChanged: (f) {
            debugPrint(f);
            setState(() {
              secilenModelNo = f;
              geriB.modelNo=secilenModelNo;

            });
            siparisAdlari(secilenModelNo).then((degisken){
              setState((){
                siparisler = degisken;
              });
            });
          },
          value: secilenModelNo,

        ),
      ),
    );
  }

  _buildUrunProblemi(){

    return Container(
      width: 300,
      child: Wrap(
        spacing: 5.0,
        children:urunProblemlerString
            .map(
              (e) => Padding(
            padding: const EdgeInsets.only(top: 20),
            child: FilterChip(
              label: Text(e),
              selected: selectedItem.contains(e),
              onSelected: (bool value) {

                removeItemByLabel(e);
                if(selectedItem.contains(e)) {
                  selectedItem.remove(e);
                  removeItemByLabel(e);
                }
                else {
                  selectedItem.add(e);
                  secilenUrunProblemi = e ;
                  secilen_problem.add(TipiDetayi(problemTipi: secilenUrunProblemi));


                }
                setState(() {
                  print(secilen_problem);
                  geriB.tipiDetayi=secilen_problem;
                });
              },
            ),
          ),
        )
            .toList(),
      ),
    );


  }

  _buildDepartmanProblemi(){
    return Container(
      width: 300,
      child: Wrap(
        spacing: 5.0,
        children:dptProblemlerString
            .map(
              (e) => Padding(
            padding: const EdgeInsets.only(top: 20),
            child: FilterChip(
              label: Text(e),
              selected: selectedItem.contains(e),
              onSelected: (bool value) {
                removeItemByLabel(e);
                if(selectedItem.contains(e)) {
                  selectedItem.remove(e);
                  //  removeItemByLabel(e);
                }
                else {
                  selectedItem.add(e);
                  secilenDepartmanProblemi = e ;
                  debugPrint(secilenDepartmanProblemi);

                  secilen_problem.add(TipiDetayi(problemTipi: secilenDepartmanProblemi));
                }

                setState(() {
                  print(secilen_problem);
                  //print(tipDetay1.toMap());
                  geriB.tipiDetayi=secilen_problem;
                  //print(geriB.tipiDetayi?.map((e)=> e.toMap()).toList());

                });
              },
            ),
          ),
        )
            .toList(),
      ),
    );
  }

  _buildSiparisNo(){
    return Form(
      key: _formKey6,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Container(
        width: 190,
        //  height: 80 ,
        child: DropdownButtonFormField<String>(
          dropdownColor: Colors.white,
          focusColor: Colors.white,
          decoration: InputDecoration(
            border:OutlineInputBorder(),
            errorBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                    width: 1, color: Colors.red),
                borderRadius: BorderRadius.circular(10)),
          ),
          validator: (value){
            if (value== null || value.isEmpty ){
              return "Boş bırakmayınız";
            }
            return null;
          },
          hint: Text("Seçiniz"),
          items: siparisler.map<DropdownMenuItem<String>>((SiparisModel value) {
            return DropdownMenuItem<String>(
              value: value.siparisNo,
              child: Text(value.siparisNo),
            );
          }).toList(),
          onChanged: (i) {
            setState(() {
              secilenSiparisNo= i;
              geriB.siparisNo=secilenSiparisNo;

            });
          },
          value: secilenSiparisNo,
        ),
      ),
    );
  }

  /*_buildgeribildirim(){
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
             secilenKisi= null ;
             secilenBildirenKisi= null ;
             secilenTur= null ;
             secilenTip = null ;
             secilenNeden= null ;
             secilenModelNo = null;
             secilenUrunProblemi= null;
             secilenDepartmanProblemi= null ;
             secilenSiparisNo= null;
           });
           ScaffoldMessenger.of(context).showSnackBar(
             SnackBar(content: Text("Geri bildiriminiz silindi")),
           );
         },
         child: Text("Sil",
           style: GoogleFonts.cabin(
               fontSize: 16,
               fontWeight: FontWeight.w200,
               color: Colors.black  ),),

       ),
       SizedBox(width: 16.0),
       ElevatedButton(
         style: ButtonStyle(
             backgroundColor: WidgetStateColor.resolveWith(getColor),
             shape: WidgetStateProperty.all(
                 RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
             )
         ),
         onPressed: () async{
           geriB.tipiDetayi=secilen_problem;
           geriB.dptId=dpt_id;
           geriB.durum=durum;
           geriB.magazaId=magaza_id;
           geriB.magazaPerId=magaza_per_id;
           DateTime selectedDate = DateTime.now();
           DateTime now = DateTime(selectedDate.year,selectedDate.month,selectedDate.day);
           geriB.tarih=now;
           debugPrint(durum.toString());
           debugPrint(icerik);
           debugPrint(secilenSiparisNo.toString());
           await gbYolla(geriB);

           /*if(_formKey.currentState?.validate()?? false){
           }
           if (_formKey1.currentState?.validate()?? false ){
           }
           if(_formKey2.currentState?.validate()?? false ){
           }
           if(_formKey3.currentState?.validate()?? false ){
           }
           if (secilenNeden != null) {
             if(_formKey4.currentState?.validate()?? false ){
             }
           }
           if (secilenModelNo != null) {
             if(_formKey5.currentState?.validate()?? false ){
             }
           }

           if (secilenSiparisNo!= null) {
             if(_formKey6.currentState?.validate()?? false ){
             }
           }
           /*if(_formKey7.currentState?.validate()?? false ){
           }*/

             ScaffoldMessenger.of(context).showSnackBar(
               SnackBar(content: Text("Geri bildiriminiz gönderildi")),
             );
           */

           /* if (secilenUrunProblemi== null){
            // secilen_problem!.add(secilenDepartmanProblemi);
             geriB.tipiDetayi =;
           }

           else {secilen_problem!.add(secilenUrunProblemi);}*/


           /*GbYollaModel (tur: secilenTur, tarih: now, durum: durum, icerik: icerik!,
               magazaPersonelIsim: secilenKisi, magazaPerId: magaza_per_id,
               attachment: attachment, tipi: tipi, modelNo: secilenModelNo,
               siparisNo: secilenSiparisNo, dptId: dpt_id,
               tipiDetayi: secilen_problem,
               modelGenel: modelGenel, gonderen: gonderen,
               magazaId: magaza_id);*/

           /*gbYolla(secilen_problem!,
                secilenModelNo, modelGenel, tipi!, secilenTur!,
               gonderen!, secilenKisi!, magaza_id, magaza_per_id,attachment,now, dpt_id,durum,icerik,secilenSiparisNo);*/
         },
         child: Text("Gönder",
           style: GoogleFonts.cabin(
               fontSize: 16,
               fontWeight: FontWeight.w200,
               color: Colors.black           ),),

       ),

     ]


    );
  }*/

  _buildgeribildirim() {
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
              secilenKisi = null;
              secilenBildirenKisi = null;
              secilenTur = null;
              secilenTip = null;
              secilenNeden = null;
              secilenModelNo = null;
              secilenUrunProblemi = null;
              secilenDepartmanProblemi = null;
              secilenSiparisNo = null;
              icerik=null;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Geri bildiriminiz silindi")),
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
              geriB.tipiDetayi = secilen_problem;
              geriB.dptId = dpt_id;
              geriB.durum = durum;
              geriB.magazaId = magaza_id;
              DateTime selectedDate = DateTime.now();
              DateTime now = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
              geriB.tarih = now;
              gbYolla(geriB);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Geri bildiriminiz gönderildi")),
              );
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
    final formKeys = [
      _formKey,
      _formKey1,
      _formKey2,
      _formKey3,
      _formKey7,
      if (secilenNeden != null) _formKey4,
      if (secilenModelNo != null) _formKey5,
      if (secilenSiparisNo != null) _formKey6,

    ];
    for (var formKey in formKeys) {
      if (formKey.currentState == null || !formKey.currentState!.validate()) {
        return false;
      }
    }
    return true;
    }
}