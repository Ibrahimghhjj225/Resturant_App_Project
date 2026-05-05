import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:resturant_app/core/constant/config.dart';
import 'package:resturant_app/pages/tips/tips.dart';

class GetStart extends StatelessWidget {
  const GetStart({super.key});

  @override
  Widget build(BuildContext context) {
    double myheight = MediaQuery.of(context).size.height/3;
    return Scaffold(
    body: new Container(
      child: Column(
        children: <Widget>[
          new Container(
            height: myheight*2,
            decoration: BoxDecoration(
              color: Colors.white,
              image: DecorationImage(image: AssetImage("assets/images/logo2.jfif"),fit: BoxFit.contain)
            ),
          ),
          new Container(
            height: myheight,
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColor.primaryColor,
              boxShadow: [
                BoxShadow(
                  color: AppColor.grey,
                  spreadRadius: 5,
                  blurRadius: 7,
                  offset: Offset(0, 3)
                )
              ],
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: ListView(
              children: [
                Column(
                  textDirection: TextDirection.rtl,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("أشهى المأكولات",textAlign: TextAlign.right,style: TextStyle(color: AppColor.black,fontSize: 24,fontWeight: FontWeight.bold),),
                    Container(
                      margin: EdgeInsets.only(bottom: 20),
                      child: Text("أفضل المأكولات تجدونها في مطعمنا اللذيذ",textAlign: TextAlign.right,style: TextStyle(color: AppColor.grey,fontSize: 16),)),
                    Container(padding: EdgeInsetsGeometry.only(
                      left: 30,right: 30,top: 5,bottom: 5,
                    ),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20)
                      ),
                      child: GestureDetector(
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                          decoration: BoxDecoration(
                            color: AppColor.white,
                            borderRadius: BorderRadius.circular(20)
                          ),
                          child: Text("ابدأ من هنا",style: TextStyle(fontSize: 20,color: AppColor.black))),
                      onTap: (){
                        Navigator.of(context).push(MaterialPageRoute(builder: (context){
                          return Tips();
                        }));
                        /*
                        Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => Register()));
                        */ 
                      },
                     
                      )
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    ),
    );
  }
}