import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loginuicolors/departman_gorevlisi/departman_ui.dart';
import 'package:loginuicolors/magaza_personeli/magaza_per_ekran%C4%B1.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_model.dart';

class LoginSayfasi extends StatefulWidget {
  @override
  _LoginSayfasiState createState() => _LoginSayfasiState();
}


class _LoginSayfasiState extends State<LoginSayfasi> {
  bool _beniHatirla = false;
  bool _passwordVisible = false;
  String? username;
  String? password;
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void initState() {
    super.initState();
    _passwordVisible = false; // Şifre başlangıçta gizli olacak
    _loadUserInfo();
  }

  Future<void> _loadUserInfo() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _beniHatirla = prefs.getBool('beniHatirla') ?? false;
      if (_beniHatirla) {
        username = prefs.getString('username');
        password = prefs.getString('password');
        _usernameController.text = username ?? '';
        _passwordController.text = password ?? '';
      }
    });
  }

  Future<void> _saveUserInfo() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool('beniHatirla', _beniHatirla);
    if (_beniHatirla) {
      prefs.setString('username', username ?? '');
      prefs.setString('password', password ?? '');
    } else {
      prefs.remove('username');
      prefs.remove('password');
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width:   MediaQuery.of(context).size.width ,
        height:  MediaQuery.of(context).size.height,
        child: Row(
          //mainAxisAlignment: MainAxisAlignment.start,
            children: [
            Expanded(
              flex: 2,
              child: Column(
                //mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      Row(
                        //mainAxisAlignment: MainAxisAlignment.start,
                        //crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                              "assets/jimmy.jpg",
                              //fit: BoxFit,
                              width: 220,
                              height: 220,
                              alignment: Alignment.topLeft,

                            ),
                        ],
                      ),
                      Positioned(
                        bottom: 50,
                        left: 100,
                        child: Text(
                          'geri bildirim sistemi',
                            style: GoogleFonts.antonio(
                            fontSize: 45,
                            fontWeight: FontWeight.w800,
                            color: Colors.deepPurple[700],
                          ),
                        ),
                      ),]
                    ),

                  CarouselSlider(
                    options: CarouselOptions(
                      height: 500,
                        autoPlay: true,
                        autoPlayInterval: Duration(seconds: 6)),
                    items: [
                       Image(image: NetworkImage("assets/jim1.jpg"))
                      ,Image(image: NetworkImage("https://pazarlamaturkiye.com/wp-content/uploads/2021/08/1629984534-jimmykey-1024x683.jpg"),)
                      ,Image(image: NetworkImage("https://sabr.org/wp-content/uploads/2012/01/14-Key-Jimmy-Headshot.jpg"))
                      ,Image(image: NetworkImage("https://mdsassets.emaarmalls.com/mds/uploads/store/mainPicture/66338e52db28c.jpg"))
                      ,Image(image: NetworkImage("https://pazarlamaturkiye.com/wp-content/uploads/2021/08/1629984534-jimmykey-scaled.jpg"))]
                        .map((i) {
                      return Builder(
                        builder: (BuildContext context) {
                          return Container(

                            width:   MediaQuery.of(context).size.width,
                            //width: 1000,
                            height: 300,
                            //margin: EdgeInsets.only(top: 250),
                            decoration: BoxDecoration(

                                color: Colors.white
                            ),
                            child: i,
                          );
                        },
                      );
                    }).toList(),
                  ),
                ]
                  ),
              ),


                Expanded(
                  flex: 1,
                  child: Container(
                    width: 550, // Genişliği ayarla
                    padding: EdgeInsets.all(5.0),
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(100, 150, 100, 100),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: <Widget>[


                        Text(
                          'Hoşgeldiniz...',
                          style: GoogleFonts.antonio(
                            fontSize: 50,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        SizedBox(height: 5,),
                          Text("lütfen hesabınıza giriş yapınız",
                         style: GoogleFonts.cabin(
                           fontSize: 15,
                           fontWeight: FontWeight.w800,
                           color: Colors.deepPurple[700],
                         ),
                       ),


                       SizedBox(height: 50),

                         SizedBox(
                            width: 250,
                            height: 75,
                            child: TextField(
                              controller: _usernameController,
                              onChanged: (value) {
                                username = value;


                              },
                              expands: false,
                              maxLines: null,
                              keyboardType: TextInputType.multiline,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(),
                                labelText: 'Kullanıcı Adı',
                                hintText: 'kullanıcı adınızı giriniz',
                                    suffixIcon: Icon(
                                      Icons.supervised_user_circle,

                          )
                            ),
                          ),

                          ),
                         SizedBox(height: 10),

                          SizedBox(
                            width: 250,
                            height: 60,
                            child: TextField(
                              //controller: _passwordController,
                              onChanged: (value) {
                              password= value;
                            },

                              expands: false,
                              obscureText: !_passwordVisible, // Şifre gizliliği burası sıkıntılı
                              keyboardType: TextInputType.number,


                              decoration: InputDecoration(
                                border: OutlineInputBorder(),
                                labelText: 'Şifre',
                                hintText: 'şifrenizi giriniz',
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _passwordVisible ? Icons.visibility : Icons.visibility_off,
                                  ),
                                  onPressed: (){
                                   setState(() {
                                     _passwordVisible = !_passwordVisible;
                                   });
                                  },
                            )
                          ),
                        ),
                      ),


                        Row(
                          children: <Widget>[
                            Checkbox(
                              value: _beniHatirla,
                              onChanged: (bool? value) {
                                setState(() {
                                  _beniHatirla = value ?? false;
                                });
                                // checkbox state değişimi burada işlenebilir
                              },
                            ),
                            Text('beni hatırla'),
                          ],
                        ),
                          SizedBox(height: 30), //beni hatırla ve altındaki butonlara boşluk

                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 60),
                            child: Column(
                              children: [
                                ElevatedButton(
                                  onPressed: () {
                                    LoginBilgisiniAl(username, password).then((liste1)async{
                                      //liste1[0].id;
                                      if (liste1[0].id == -1) {
                                        return showDialog(context: context, builder: (BuildContext context) {
                                          return AlertDialog(
                                              title: const Text('Hatalı Giriş'),
                                              content: const Text(
                                                  'Kullanıcı adı veya şifre hatalı. Lütfen tekrar deneyiniz.'
                                              ),

                                          );});
                                      }else
                                        await _saveUserInfo();
                                        if(liste1.first.departmanTipi=="Mağaza")
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                              builder:(context)=>MagazaPerEkrani(departmanId: liste1.first.id),
                                            ),
                                          );
                                        else if(liste1.first.departmanTipi=="Üretim")
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder:(context)=>DepartmanUi(departmanId: liste1.first.id),
                                            ),
                                          );


                                        // Hata durumunda yapılacak işlemler
                                      }



                                    );
                                    },
                                  style: ElevatedButton.styleFrom(
                                    padding: EdgeInsets.all(20),
                                    foregroundColor: Colors.white,
                                    backgroundColor: Colors.black, // Buton metin rengi
                                  ),
                                  child: Text('Giriş Yap'),
                                ),


                                SizedBox(height: 10),

                                TextButton(
                                  onPressed: () {
                                    //şifremi unuttum işlemleri
                                  },

                                  child: Text('Şifremi Unuttum',
                                    style: TextStyle(
                                      decoration: TextDecoration.underline,
                                      color: Colors.black,
                                      //fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                        ],
                      ),
                    ),
                    ),
                ),
            ]
          ),

      ),

    );
  }
}
