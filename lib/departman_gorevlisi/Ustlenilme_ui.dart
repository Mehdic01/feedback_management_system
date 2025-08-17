import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:loginuicolors/departman_gorevlisi/Ustlenilme_model.dart';

class UstlenilmeUi extends StatefulWidget {
  const UstlenilmeUi({super.key});

  @override
  State<UstlenilmeUi> createState() => _UstlenilmeUiState();
}

class _UstlenilmeUiState extends State<UstlenilmeUi> {
  List<UstlenilmeModel> onunedusecekGB = [];
  String? dropdownvalue;
  List<String> durumlar = <String>["taslak", "işleniyor", "tamamlandı", "hepsi"];
  String searchString = "";
  bool isSortAsc = true;
  int? sortColumnIndex;
  bool light = false;

  List<UstlenilmeModel> asilListe2 = [];


  //****************************************METODLAR******************************

  Widget gbicon(durum) {
    if (durum == "taslak") {
      return Image.asset('assets/taslak.png', width: 30, height: 30);
    } else if (durum == "tamamlandı") {
      return Image.asset('assets/tamamlandı.png', width: 30, height: 30);
    } else {
      return Image.asset('assets/isleniyor.png', width: 30, height: 30);
    }
  }



  void gbyiListedenSil(id) {
    setState(() {
      onunedusecekGB.removeWhere((element) => element.gbId == id);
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

  List<UstlenilmeModel> asilListe3 = [];
  void initState() {
    super.initState();
    ustlenilmekaydiniAl(1).then((variable) {
      setState(() {
        onunedusecekGB = variable;
        asilListe3 = onunedusecekGB;
      });
    });
  }
  
  void SadeceOadaminUstleri(int? durum){
    setState(() {
     //asilListe2 = [];
      int liste_uzunlugu = onunedusecekGB.length;
      if (durum == 1) {
        asilListe3 = [];
        for (var i = 0; i < liste_uzunlugu; i++) {
          if (onunedusecekGB[i].dptGorevliId == 1) {
            asilListe3.add(onunedusecekGB[i]);
          }
        }
      }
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
                    Text(
                      onunedusecekGB.first.magazaPersonelIsim,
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
                  padding: EdgeInsets.only(right: 20),
                  margin: EdgeInsets.only(top: 100),
                  height: 50,
                  child: Switch(
                    // This bool value toggles the switch.
                    value: light,
                    activeColor: Colors.red,
                    onChanged: (bool value) {
                      setState(() {
                        if(value == true){
                          SadeceOadaminUstleri(1);
                        }
                        else{
                          asilListe2;
                        }
                        light = value;
                      });
                    },
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 5),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 15, left: 15, right: 15),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  //borderRadius: BorderRadius.all(Radius.circular(16.0)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 5,
                      blurRadius: 5,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: light
                    ? Center(
                  child: DataTableFiltre(),

                )
                    : DataTableFull(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Column DataTableFull() {
    return Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        flex: 3,
                        child: Container(
                          margin: EdgeInsets.only(left: 20),
                          child: Text(
                            "Geri Bildirimler",
                            style: GoogleFonts.antonio(
                              fontWeight: FontWeight.w800,
                              fontSize: 30,
                            ),
                          ),
                        ),
                      ),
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
                              hintText: "metin yazınız",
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
                          columns: <DataColumn>[
                            DataColumn(label: Text("")),
                            DataColumn(
                              tooltip: "tıklarsanız sıralanacaktır",
                              mouseCursor: WidgetStateMouseCursor.clickable,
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
                              mouseCursor: WidgetStateMouseCursor.clickable,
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
                                child: Text(
                                  "İçerik",
                                  style: GoogleFonts.lato(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                  ),
                                ),
                              ),
                            ),
                            DataColumn(
                              label: Expanded(
                                child: Text(
                                  "Durum",
                                  style: GoogleFonts.lato(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                  ),
                                ),
                              ),
                            ),
                          ],
                          rows: filteredFeedbacks(onunedusecekGB, searchString).map((e) => DataRow(cells: [
                            DataCell(gbicon(e.durum)),
                            DataCell(Text(e.gbId.toString())),
                            DataCell(Text(DateFormat('dd/MM/yyyy').format(DateTime.parse(e.tarih.toString())))),
                            DataCell(Text(e.magazaPersonelIsim)),
                            DataCell(Container(
                              width: 200, // Genişliği belirleyin
                              child: Text(
                                e.icerik,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 2,
                                softWrap: true,
                              ),
                            )),
                            DataCell(Text(e.durum)),
                          ])).toList(),
                        ),
                      ),
                    ),
                  ),
                ],
              );
  }

  Column DataTableFiltre() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 3,
              child: Container(
                margin: EdgeInsets.only(left: 20),
                child: Text(
                  "Geri Bildirimler",
                  style: GoogleFonts.antonio(
                    fontWeight: FontWeight.w800,
                    fontSize: 30,
                  ),
                ),
              ),
            ),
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
                    hintText: "metin yazınız",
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
                columns: <DataColumn>[
                  DataColumn(label: Text("")),
                  DataColumn(
                    tooltip: "tıklarsanız sıralanacaktır",
                    mouseCursor: WidgetStateMouseCursor.clickable,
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
                    mouseCursor: WidgetStateMouseCursor.clickable,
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
                      child: Text(
                        "İçerik",
                        style: GoogleFonts.lato(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Expanded(
                      child: Text(
                        "Durum",
                        style: GoogleFonts.lato(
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
                rows: filteredFeedbacks3(asilListe3, searchString).map((e) => DataRow(cells: [
                  DataCell(gbicon(e.durum)),
                  DataCell(Text(e.gbId.toString())),
                  DataCell(Text(DateFormat('dd/MM/yyyy').format(DateTime.parse(e.tarih.toString())))),
                  DataCell(Text(e.magazaPersonelIsim)),
                  DataCell(Container(
                    width: 200, // Genişliği belirleyin
                    child: Text(
                      e.icerik,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      softWrap: true,
                    ),
                  )),
                  DataCell(Text(e.durum)),
                  DataCell(FilledButton.tonalIcon(
                    onPressed: () {}, //buna basınca cevap ver ekranına gidecek
                    icon: const Icon(Icons.add,color: Colors.white,),
                    label: const Text('Cevap Ver',style: TextStyle(color: Colors.white,fontSize: 16) ,),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                  ),
                  ),
                ])).toList(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}


List<UstlenilmeModel> filteredFeedbacks(List<UstlenilmeModel> asilListe2, String searchString) {
  return asilListe2.where((feedback) => feedback.icerik.toLowerCase().contains(searchString.toLowerCase())).toList();
}

List<UstlenilmeModel> filteredFeedbacks3(List<UstlenilmeModel> asilListe3, String searchString) {
  return asilListe3.where((feedback) => feedback.icerik.toLowerCase().contains(searchString.toLowerCase())).toList();
}

