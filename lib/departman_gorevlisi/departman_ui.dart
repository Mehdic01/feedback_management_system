import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '/magaza_personeli/detay_gor.dart';

import '../magaza_personeli/magaza_per_model.dart';
import 'deparman_model.dart';
import 'Ustlenilme_ui.dart';



class DepartmanUi extends StatefulWidget {
  final int departmanId;
  const DepartmanUi({required this.departmanId});

  @override
  State<DepartmanUi> createState() => _DepartmanUiState();
}

class _DepartmanUiState extends State<DepartmanUi> {
  List<DepartmanModel> onunedusecekGB=[];
  String? dropdownvalue;
  List<String> durumlar = <String>["taslak", "işleniyor", "tamamlandı","hepsi"];
  String searchString = "";
  bool isSortAsc = true;
  int? sortColumnIndex;


  List<DepartmanModel> asilListe2 = [];

//****************************************METODLAR******************************


  Widget gbicon(durum) {
    if (durum == "taslak"){
      return Image.asset('assets/taslak.png', width: 30, height: 30);
    }
    else if(durum == "tamamlandı"){
      return Image.asset('assets/tamamlandı.png', width: 30, height: 30);
    }
    else{
      return Image.asset('assets/isleniyor.png', width: 30, height: 30);
    }
  }
  bool taslakmi(durum){
    if(durum == "taslak"){
      return true;
    }else{
      return false;
    }
  }

  void gbyiListedenSil(id){
    setState((){
      onunedusecekGB.removeWhere((element) =>element.gbId== id);
      asilListe2.removeWhere((element) => element.gbId == id);
    });
  }
  
  
  void _tarihegoresirala() {
    setState(() {
      if (isSortAsc) {
        asilListe2.sort((a, b) => a.tarih.compareTo(b.tarih));
      } else {
        asilListe2.sort((a, b) => b.tarih.compareTo(a.tarih));
      }
      isSortAsc = !isSortAsc;
    });
  }
  void _idyegoresirala() {
    setState(() {
      if (isSortAsc) {
        asilListe2.sort((a, b) => a.gbId.compareTo(b.gbId));
      } else {
        asilListe2.sort((a, b) => b.gbId.compareTo(a.gbId));
      }
      isSortAsc = !isSortAsc;
    });
  }


  void initState() {
    super.initState();
    departmanGBlerial(widget.departmanId).then((variable) {
      setState(() {

        onunedusecekGB = variable;
        asilListe2 = onunedusecekGB;

      });
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: onunedusecekGB.isEmpty
          ? Center(child: CircularProgressIndicator()) // Boş liste olduğunda yükleniyor göstergesi
          : Column(
        children: [
          Row(
            //mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: SizedBox()),
              Expanded(
                flex: 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                        margin: EdgeInsets.only(top: 30),
                        child: Image.asset('assets/people.png', width: 90, height: 90)),
                    Text(onunedusecekGB.first.dptIsim,
                      style: GoogleFonts.antonio(
                        fontWeight: FontWeight.w900,
                        fontSize: 40,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  padding: EdgeInsets.only(right: 20,),
                  margin: EdgeInsets.only(top: 100),
                  height: 50,
                  child:  FilledButton.tonalIcon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => UstlenilmeUi()),
                      );
                    },
                    icon: const Icon(Icons.arrow_circle_right_outlined,color: Colors.white,),
                    label: const Text('ÜSTLENİLMİŞLER\n      OLAN',style: TextStyle(color: Colors.white,fontSize: 15) ,),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.lightBlueAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 5,),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 15,left: 15,right: 15),
              child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    //borderRadius: BorderRadius.all(Radius.circular(16.0)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 5,
                        blurRadius:5,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),



                  child: Column(
                      children:[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [

                            Expanded(
                                flex: 3,
                                child: Container(
                                  margin: EdgeInsets.only(left: 20),
                                  child: Text("Geri Bildirimler",style: GoogleFonts.antonio(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 30,
                                  ),),
                                )),

                            Expanded(
                              flex: 1,
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: TextField(
                                  onChanged: (value) {
                                    setState(() {
                                      searchString = value;
                                    });
                                  },
                                  decoration: InputDecoration(
                                    labelText: "İçeriğine Göre Ara",
                                    hintText: "metin yazınz",
                                    prefixIcon: Icon(Icons.search),
                                    border: OutlineInputBorder(
                                      //borderRadius: BorderRadius.all(Radius.circular(25.0)),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Expanded(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: SingleChildScrollView(
                              scrollDirection: Axis.vertical,

                              child: DataTable(
                                  headingRowHeight: 70,
                                  sortColumnIndex: sortColumnIndex,
                                  sortAscending: isSortAsc,
                                  showBottomBorder: true,


                                  columns:  <DataColumn>[
                                    DataColumn(label: Text(""),),
                                    DataColumn(
                                      tooltip: "tıklarsanız sıralanacaktır",
                                      mouseCursor:  WidgetStateMouseCursor.clickable,
                                      label: Text(
                                        'Geribildirim ID',
                                        style: GoogleFonts.lato(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 20,
                                        ),
                                      ),
                                      onSort: (int columnIndex, bool ascending) {
                                        _idyegoresirala(); //gb id'sine göre sırala
                                      },
                                    ),
                                    DataColumn(
                                      tooltip: "tıklarsanız sıralanacaktır",
                                      mouseCursor:  WidgetStateMouseCursor.clickable,
                                      label: Text(
                                        'Tarih',
                                        style: GoogleFonts.lato(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 20,
                                        ),
                                      ),
                                      onSort: (int columnIndex, bool ascending) {
                                        _tarihegoresirala(); //tarihe göre sırala
                                      },
                                    ),
                                    DataColumn(
                                      label: Text(
                                        'Geribildirimi Veren',
                                        style: GoogleFonts.lato(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 20,
                                        ),
                                      ),
                                    ),

                                    DataColumn(
                                      label: Expanded(
                                        child: Text("İçerik",
                                          style: GoogleFonts.lato(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 20,
                                          ),
                                        ),
                                      ),
                                    ),
                                    DataColumn(
                                      label: Expanded( //expandedi kapatmayı dene
                                        child: Text("Durum", style: GoogleFonts.lato(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 20,
                                        ),
                                        ),

                                      ),
                                    ),
                                    DataColumn(
                                      label: Text(
                                        '',
                                        style: TextStyle(fontStyle: FontStyle.italic),
                                      ),
                                    )
                                  ],
                                  rows: filteredFeedbacks(asilListe2,searchString).map((e) => DataRow(cells: [
                                    DataCell(gbicon(e.durum)),
                                    DataCell(Text(e.gbId.toString()),),
                                    DataCell(Text(DateFormat('dd/MM/yyyy').format(DateTime.parse(e.tarih.toString())))),
                                    DataCell(Text(e.magazaPersonelIsim)),
                                    DataCell(Container(
                                      width: 200, // Genişliği belirleyin
                                      child: Text(e.icerik,overflow: TextOverflow.ellipsis,maxLines: 2,softWrap: true,),),
                                    ),
                                    DataCell(Text(e.durum)),
                                    DataCell(Row(
                                      children: [

                                        IconButton(onPressed: () async{
                                          return showDialog(context: context, builder: (BuildContext context){
                                            return AlertDialog(
                                              title: Text("gbler"),
                                              content: DetayGoster(GBid: e.gbId),
                                            );
                                          });
                                        }, icon: Icon(Icons.lightbulb_circle),
                                          tooltip: "detayını gör",),
                                        IconButton(onPressed: () {
                                            showDialog(context: context, builder: (BuildContext context) {
                                              return AlertDialog(
                                                title: Text("Uyarı!"),
                                                content: Text(
                                                    "Bu geri bildirimi üstlenmek istediğinizden emin misiniz?"),
                                                actions: [
                                                  TextButton(
                                                    onPressed: () {
                                                      Navigator.of(context).pop();
                                                    },
                                                    child: Text("Hayır"),
                                                  ),
                                                  TextButton(
                                                    onPressed: () {
                                                      UstkaydiOlustur(e.gbId,1,e.tarih);
                                                      Navigator.of(context).pop();
                                                      gbyiListedenSil(e.gbId);
                                                      //burda üstüne tıkladığı geri bildirim üstlenilmiş ekranına gidecek
                                                    },
                                                    child: Text("Evet"),
                                                  ),
                                                ],
                                              );
                                          });

                                        },
                                          icon: Icon(Icons.back_hand),
                                          tooltip: "bu kaydı üstlen",

                                          ),
                                        ],
                                      ),
                                    ),
                                  ]),).toList()
                              ),
                            ),
                          ),
                        ), ]
                  )
              ),
            ),
          ),
        ],
      ),
    );
  }
}


List<DepartmanModel> filteredFeedbacks(List<DepartmanModel>asilListe2,String searchString) {

  return asilListe2
      .where((feedback) =>
      feedback.icerik.toLowerCase().contains(searchString.toLowerCase()))
      .toList();
}


