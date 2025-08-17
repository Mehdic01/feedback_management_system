
import 'package:loginuicolors/departman_gorevlisi/fbCevapOlustur.dart';
import 'package:loginuicolors/magaza_personeli/charts.dart';
import 'package:loginuicolors/departman_gorevlisi/Ustlenilme_ui.dart';
import 'package:loginuicolors/departman_gorevlisi/departman_ui.dart';
import 'package:loginuicolors/magaza_personeli/dashbord_ui.dart';
import 'package:loginuicolors/magaza_personeli/detay_gor.dart';
import 'package:loginuicolors/magaza_personeli/magaza_per_ekran%C4%B1.dart';
import 'login/login_sayfasi.dart';
import 'fbOlusturModel/FbOLustur.dart';


void main() {
  runApp(MyApp());


}

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
   return MaterialApp(
     debugShowCheckedModeBanner: false,
     home: Scaffold(

       //body: LoginSayfasi(),
       body: LoginSayfasi(),

      ),
   );
  }
}










