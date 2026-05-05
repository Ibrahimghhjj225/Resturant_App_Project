import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:resturant_app/pages/account/register.dart';
import 'package:resturant_app/core/constant/config.dart';


class Tips extends StatefulWidget {
  @override
  _TipsState createState() => _TipsState();
}

class _TipsState extends State<Tips> {
   final PageController _controller = PageController();
  int currentPage = 0;

  var myarr = [
    {
      "title": "ابحث عن المأكولات التي تحبها",
      "info": "افضل الاطعمة تجدها في التطبيق من هنا يمكنك البدء",
      "image": "assets/images/image1.jfif"
    },
    {
      "title": "كل ما تشتهيه لدينا",
      "info": "مع أفضل الوجبات السريعة",
      "image": "assets/images/image2.jfif"
    },
    {
      "title": "مع ميزة التوصيل ",
      "info": "اطلب من خلال التطبيق تصل اليك وجباتك",
      "image": "assets/images/image3.jfif"
    }
  ];
  @override
  Widget build(BuildContext context) {
    double myheight = MediaQuery.of(context).size.height / 6;
    return Scaffold(
      body: new Container(
          child: Column(
        children: <Widget>[
          new Container(
            alignment: Alignment.bottomRight,
            padding: EdgeInsets.only(top: 40.0, right: 30.0),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (context) => Register()));
              },
              child: Text(
                "دخول",
                style: TextStyle(fontSize: 22.0, color: AppColor.primaryColor),
              ),
            ),
          ),
          new Container(
  height: myheight * 4,
  child: Column(
    children: [
      Expanded(
        child: PageView.builder(
          controller: _controller,
          onPageChanged: (index) {
            setState(() {
              currentPage = index;
            });
          },
          itemCount: myarr.length,
          itemBuilder: (context, i) {
            return SingleTips(
              title: myarr[i]["title"]!,
              info: myarr[i]["info"]!,
              image: myarr[i]["image"]!,
            );
          },
        ),
      ),

      /// 🔥 Indicator جديد (بديل المكتبة)
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(myarr.length, (index) {
          return AnimatedContainer(
            duration: Duration(milliseconds: 300),
            margin: EdgeInsets.symmetric(horizontal: 4),
            width: currentPage == index ? 20 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: currentPage == index ? AppColor.primaryColor : Colors.grey,
              borderRadius: BorderRadius.circular(4),
            ),
          );
        }),
      ),

      SizedBox(height: 10),
    ],
  ),
),
          Expanded(
            child: new Container(
              padding: EdgeInsets.all(10.0),
              child: ListView(
                children: <Widget>[
                  Column(
                    textDirection: TextDirection.rtl,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      MaterialButton(
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => Register()));
                        },
                        child: Container(
                          alignment: Alignment.center,
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15.0),
                            color: AppColor.primaryColor,
                          ),
                          child: Text(
                            "انشاء حساب",
                            style:
                                TextStyle(fontSize: 20.0, color: Colors.black),
                          ),
                        ),
                      ),
                      MaterialButton(
                        onPressed: () {},
                        child: Container(
                          alignment: Alignment.center,
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15.0),
                            color: Colors.grey[300],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              FaIcon(
                                FontAwesomeIcons.facebookF,
                                size: 15.0,
                              ),
                              Text(
                                "متابعة باستخدام الفيس بوك",
                                style: TextStyle(
                                    fontSize: 20.0, color: Colors.black),
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      )),
    );
  }
}

class SingleTips extends StatelessWidget {
  final String title;
  final String info;
  final String image;

  SingleTips({ required this.title, required this.info, required this.image});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Expanded(
            child: Container(
          alignment: Alignment.center,
          child: Image.asset(
            image,
            fit: BoxFit.fill,
          ),
        )),
        new Padding(
            padding: EdgeInsets.all(5),
            child: Text(
              title,
              style: TextStyle(
                  color: AppColor.primaryColor,
                  fontSize: 24.0,
                  fontWeight: FontWeight.bold),
            )),
        new Padding(
            padding: EdgeInsets.only(bottom: 70.0),
            child: Text(
              info,
              style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold),
            ))
      ],
    );
  }
}
