
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import 'charts.dart';
import 'dashboard_model.dart';

class DashboardUi extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => _DashbordState();
}

class _DashbordState extends State<DashboardUi> {
  List<DashboardBilgi> dashboard = [];


  void initState() {
    dashboardbilgileriAl(1, 27,"izmir hilltown1").then((variable) {
      setState(() {
        dashboard = variable;
      });
    });
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyan[900],
      body: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 1,
              child: Column(
                children: [
                  DrawerHeader(
                    child: Column(
                      children: [
                        Image.network("https://upload.wikimedia.org/wikipedia/commons/4/49/Jimmy_Key_Logo.png"),
                        Text(dashboard.first.personelAdSoyad,style: GoogleFonts.antonio(
                          fontSize: 25,fontWeight: FontWeight.w800
                        ),),
                        Text('iyi günler dileriz', style: GoogleFonts.lato(fontSize: 16, color: Colors.white70,)),
                      ],
                    ),
                  ),
                  ListTile(
                    onLongPress: (){},
                    horizontalTitleGap: 15,
                    leading: Image.network("https://static.thenounproject.com/png/1696547-200.png",
                    height: 30,),
                    title: Text("Ana Sayfa",style: GoogleFonts.lato(fontWeight: FontWeight.w800),),
                  ),
                  ListTile(
                    onLongPress: (){},
                    horizontalTitleGap: 15,
                    leading: Image.network("https://static.vecteezy.com/system/resources/thumbnails/008/329/474/small_2x/dashboard-icon-style-free-vector.jpg",
                      height: 30,),
                    title: Text("Dashboard",style: GoogleFonts.lato(fontWeight: FontWeight.w800),),
                  )
                ],
              ),
        
            ),
            Expanded(
              flex: 5,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    margin: EdgeInsets.only(left:8,),
                    width: 1250,
                    height: 800,
                    decoration: BoxDecoration(
                      //borderRadius: BorderRadius.circular(12),
                      color: Colors.grey.shade200,
                    ),
                  ),
                  Column(
                    children: [
                      //VERİLERİN olduğu container
                      Container(
                        margin: EdgeInsets.only(bottom: 100, left: 365,top: 50),
                        width: 1050,
                        height: 180,
                        decoration: BoxDecoration(
                          color: Colors.white,

                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              margin: EdgeInsets.all(15),
                              child: Column(
                                children: [
                                  Text("TOPLAM GELEN GERİ \n    BİLDİRİM SAYISI",style: GoogleFonts.lato(
                                    fontSize: 15,
                                    color: Colors.grey.shade600,
                                  ),),
                                  Text(dashboard.first.magazaGeriBildirimSayisi.toString(),
                                    style: GoogleFonts.lato(
                                    fontSize: 25,
                                    color: Colors.red,
                                      fontWeight: FontWeight.w800,
                                  ),),
                                ],
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.all(15),
                              child: Column(
                                children: [
                                  Text("TAMAMLANAN GERİ \n    BİLDİRİM SAYISI",style: GoogleFonts.lato(
                                    fontSize: 15,
                                    color: Colors.grey.shade600,
                                  ),),
                                  Text(dashboard.first.totalTamamlandi.toString(),
                                      style: GoogleFonts.lato(
                                      fontSize: 25,
                                      color: Colors.green,
                                        fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            //containerleri ayıran çizgi
                            Container(
                              color: Colors.grey.shade200,
                              height: 180,
                              width: 20,
                            ),
                            Container(
                              margin: EdgeInsets.only(right:5 ),
                              child: PerMusCharti(data: dashboard[0]),
                            ),
                          ],
                        ),
                      ),

                      //grafların vs olduğu container
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            color: Colors.white,
                            padding: EdgeInsets.only(right: 200),
                            margin: EdgeInsets.only(left: 10),
                            height: 400,
                              width: 550,
                              child: OranCharti(data: dashboard[0],)
                          ),
                          Container(
                            height: 400,
                            width: 20,
                          ),
                          Container(
                            color: Colors.white,
                            height: 400,
                            width: 490,
                            child: DurumCharti(data: dashboard[0],),
                          )
                        ],
                      ), //FeedbackTypeChartPage(data: dashboard[0],),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}



