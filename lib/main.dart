import 'package:flutter/material.dart';
import 'package:resturant_app/core/constant/config.dart';
import 'package:resturant_app/pages/home/home.dart';
import 'package:resturant_app/pages/tips/getstart.dart';
import 'package:resturant_app/pages/tips/tips.dart';
import 'package:splashscreen/splashscreen.dart';
void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Home(),
  ));
}
class Splash extends StatefulWidget {
  @override
  _SplashState createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  Widget build(BuildContext context) {
    return new SplashScreen(
              seconds: 1,
              routeName: "/",
              navigateAfterSeconds:GetStart(),
                 // G_cus_id_val == null ? new GetStart() : new Home(),
              title: new Text(
                'مرحبا بكم في تطبيق المطعم',
                style: new TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20.0,
                    color: Colors.black),
              ),
              image: new Image.asset(//color: Colors.green,
          'assets/images/image1.jfif',),
              backgroundColor: AppColor.primaryColor,
              styleTextUnderTheLoader: new TextStyle(),
              photoSize: 100.0,
              onClick: () => print("restaurant"),
               loaderColor: Colors.black,
               loadingText: Text("Loading",style: TextStyle(color: AppColor.black),),
               loadingTextPadding: EdgeInsets.symmetric(horizontal: 10),
               useLoader: true,
            );  
            
  
}}