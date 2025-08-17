import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loginuicolors/login/login_model.dart';
import 'package:loginuicolors/magaza_personeli/detay_gor.dart';
import 'package:loginuicolors/magaza_personeli/fb_detayGoster_Model.dart';
import 'magaza_per_model.dart';
import 'package:intl/intl.dart';

class MagazaPerEkrani extends StatefulWidget{
  final int departmanId;
  const MagazaPerEkrani({required this.departmanId});
  //final LoginModel LoginBilgileri;

  @override
  MagazaState createState() => MagazaState();

}


class MagazaState extends State<MagazaPerEkrani> {

  //geri bildirimleri durumuna göre filtrelemek için durumları tutan liste
  List<String> durumlar = <String>["taslak", "işleniyor", "tamamlandı","hepsi"];
  String? dropdownvalue;
  List<GosterilecekFeedback> gosterilecekGB=[];
  bool isSortAsc = true;
  int? sortColumnIndex;
  String searchString = "";


  @override
  void initState() {
    super.initState();
    gosterilecekFeedbackleriAl(27).then((variable) {
      setState(() {

          gosterilecekGB = variable;
          asilListe = gosterilecekGB;

        });
      });
  }


 //data tablede tarihe gore sıralaması
  void _tarihegoresirala() {
    setState(() {
      if (isSortAsc) {
        asilListe.sort((a, b) => a.tarih.compareTo(b.tarih));
      } else {
        asilListe.sort((a, b) => b.tarih.compareTo(a.tarih));
      }
      isSortAsc = !isSortAsc;
    });
  }

  //data tablede gb id'sine gore sıralaması
  void _idyegoresirala() {
    setState(() {
      if (isSortAsc) {
        asilListe.sort((a, b) => a.gbId.compareTo(b.gbId));
      } else {
        asilListe.sort((a, b) => b.gbId.compareTo(a.gbId));
      }
      isSortAsc = !isSortAsc;
    });
  }


  List<GosterilecekFeedback> asilListe = [];


  void durumunaGoreFiltrele(String? durum){
    setState(() {
      asilListe = [];
      int liste_uzunlugu = gosterilecekGB.length;

      if ( durum == "taslak") {
        for(var i = 0; i < liste_uzunlugu ;i++ ){
          if(gosterilecekGB[i].durum== "taslak"){
            asilListe.add(gosterilecekGB[i]);
          }
        }
      }
      else if(durum == "işleniyor"){
        for(var i = 0; i < liste_uzunlugu ;i++ ){
          if(gosterilecekGB[i].durum== "işleniyor"){
            asilListe.add(gosterilecekGB[i]);
          }
        }
      }
      else if(durum == "tamamlandı"){
        for(var i = 0; i < liste_uzunlugu ;i++ ){
          if(gosterilecekGB[i].durum== "tamamlandı"){
            asilListe.add(gosterilecekGB[i]);
          }
        }
      }
      else if(durum == "hepsi"){
        for(var i = 0; i < liste_uzunlugu ;i++ ){
            asilListe.add(gosterilecekGB[i]);
        }
      }
    });
  }

  //gb'nin durumu taslak ise sil ve edit butonu aktif olacak fonku.
  bool taslakmi(durum){
    if(durum == "taslak"){
      return true;
    }else{
      return false;
    }
  }

  void gbyiListedenSil(id){
      setState((){
    gosterilecekGB.removeWhere((element) =>element.gbId== id);
    asilListe.removeWhere((element) => element.gbId == id);


  });
  }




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






  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.grey.shade200,
        body: gosterilecekGB.isEmpty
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
                        Text(gosterilecekGB.first.magaza,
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
                        onPressed: () {},
                        icon: const Icon(Icons.add,color: Colors.white,),
                        label: const Text('geribildirim ekle',style: TextStyle(color: Colors.white,fontSize: 16) ,),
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
                                            child: TextButton(
                                              onPressed: () async{
                                                return showDialog(context: context, builder: (BuildContext context){
                                                  return ColumnFiltreleme();
                                                });
                                              },
                                              child: Text("Durum", style: GoogleFonts.lato(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 20,
                                              ),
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
                                        rows: filteredFeedbacks(asilListe,searchString).map((e) => DataRow(cells: [
                                          DataCell(gbicon(e.durum)),
                                        DataCell(Text(e.gbId.toString()),),
                                          DataCell(Text(DateFormat('dd/MM/yyyy').format(DateTime.parse(e.tarih.toString())))),
                                        DataCell(Text(e.calisan)),
                                          DataCell(Container(
                                              width: 200, // Genişliği belirleyin
                                              child: Text(e.icerik,overflow: TextOverflow.ellipsis,maxLines: 2,softWrap: true,),),
                                          ),
                                        DataCell(Text(e.durum)),
                                        DataCell(Row(
                                          children: [
                                            IconButton(
                                              onPressed:
                                              !taslakmi(e.durum) ? null : () {
                                                showDialog(context: context, builder: (BuildContext context) {
                                                      return AlertDialog(
                                                        title: Text("Emin misiniz?"),
                                                        content: Text(
                                                            "Bu geri bildirimi silmek istediğinizden emin misiniz?"),
                                                        actions: [
                                                          TextButton(
                                                            onPressed: () {
                                                              Navigator.of(context).pop();
                                                            },
                                                            child: Text("İptal"),
                                                          ),
                                                          TextButton(
                                                            onPressed: () {
                                                              geriBildirimiSil(e.gbId);
                                                              gbyiListedenSil(e.gbId);
                                                              Navigator.of(context).pop();
                                                            },
                                                            child: Text("Sil"),
                                                          ),
                                                        ],
                                                      );
                                                    });
                                              },
                                              icon: Icon(Icons.delete_forever),
                                              tooltip: "sil",
                                            ),

                                            //bu butonun onPressed inde gb ekleme sayfasına yönelcek
                                            IconButton(onPressed: !taslakmi(e.durum) ?null : (){}, icon: Icon(Icons.edit,),
                                            tooltip: "düzenle",),


                                            IconButton(onPressed: () async{
                                              return showDialog(context: context, builder: (BuildContext context){
                                                return AlertDialog(
                                                  title: Text("gbler"),
                                                  content: DetayGoster(GBid: e.gbId),


                                                );
                                              });
                                            }, icon: Icon(Icons.lightbulb_circle),
                                            tooltip: "detayını gör",),
                                          ],
                                        )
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
  StatefulBuilder ColumnFiltreleme() {
    return StatefulBuilder(
        builder: (BuildContext context, StateSetter setState) {
          return AlertDialog(
            title: Text(
              "Durumuna Göre Görüntüleyin",
            ),
            content: DropdownButton<String>(
              value: dropdownvalue,
              hint: Text("seçiniz"),
              items: durumlar.map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? value) {
                setState(() {
                  dropdownvalue = value!;
                  durumunaGoreFiltrele(dropdownvalue);
                });
              },
            ),
          );
        }
    );
  }

}

List<GosterilecekFeedback> filteredFeedbacks(List<GosterilecekFeedback>asilListe,String searchString) {

  return asilListe
      .where((feedback) =>
      feedback.icerik.toLowerCase().contains(searchString.toLowerCase()))
      .toList();
}


