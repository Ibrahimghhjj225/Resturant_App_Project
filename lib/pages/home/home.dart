import 'package:flutter/material.dart';
import 'package:resturant_app/core/constant/config.dart';
import 'package:resturant_app/pages/drawer/drawer.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  GlobalKey<ScaffoldState> _keyDrawer = GlobalKey<ScaffoldState>();
  var myarr_category = [
    {
      "title": " التي تحبها",
      "image": "assets/images/cat/cat1.jfif"
    },
    {
      "title": "كل ما ت",
      "image": "assets/images/cat/cat2.jfif"
    },
    {
      "title": "مع ميزة ل ",
      "image": "assets/images/cat/cat3.jfif"
    },
    {
      "title": "مع ميزة ل ",
      "image": "assets/images/cat/cat4.jfif"
    },
    {
      "title": "مع ميزة ل ",
      "image": "assets/images/cat/cat5.jfif"
    },
  ];
  var myarr_product = [
    {
      "pro_id": "1",
      "pro_image": "assets/images/products/food1.jfif",
      "pro_name" : "product1",
      "pro_desc" : "hello world"
    },
    {
      "pro_id": "7",
      "pro_image": "assets/images/products/food2.jfif",
      "pro_name" : "product2",
      "pro_desc" : "hello world"
    },
    {
      "pro_id": "1",
      "pro_image": "assets/images/products/pro2.jfif",
      "pro_name" : "product1",
      "pro_desc" : "hello world"
    },
    {
      "pro_id": "1",
      "pro_image": "assets/images/products/pro3.jfif",
      "pro_name" : "product1",
      "pro_desc" : "hello world"
    },
    {
      "pro_id": "1",
      "pro_image": "assets/images/products/pro4.jfif",
      "pro_name" : "product1",
      "pro_desc" : "hello world"
    },
    {
      "pro_id": "1",
      "pro_image": "assets/images/products/pro5.jfif",
      "pro_name" : "product1",
      "pro_desc" : "hello world"
    },
    {
      "pro_id": "1",
      "pro_image": "assets/images/products/pro6.jfif",
      "pro_name" : "product1",
      "pro_desc" : "hello world"
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _keyDrawer,
      endDrawer: MyDrawer(),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 15),
        child: Column(
          children: [
            Container(
              alignment: Alignment.bottomRight,
              child: Text("توصيل الطلب الى", style: TextStyle(color: Colors.grey,fontSize: 16),),
            ),
            Directionality(textDirection: TextDirection.rtl, child: Row(
              children: [
                Text("موقع الزبون",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                Container(padding: EdgeInsets.only(right: 5),
                child: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_drop_down_outlined,color: AppColor.primaryColor)),)
              ],
            )),
            Container(padding: EdgeInsets.symmetric(vertical: 10),
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Row(children: [
                IconButton(onPressed: (){
                //  _keyDrawer.currentState?.openDrawer();
                Navigator.of(context).push(MaterialPageRoute(builder: (context)=>MyDrawer()));
                }, icon: Icon(Icons.menu_outlined,color: AppColor.primaryColor,)),
                Expanded(child: TextFormField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hint: Text("بحث", style: TextStyle(color: Colors.grey,fontSize: 16)),
                    suffixIcon: Icon(Icons.search_outlined,color: AppColor.primaryColor)
                  ),
                ))
              ],),
            ),
            ),
            Container(
              height: 100,
              padding: EdgeInsets.only(top: 10),
              child: 
                 
                  ListView.builder(
                    
                    scrollDirection: Axis.horizontal,
                    itemCount: myarr_category.length,
                    itemBuilder: (BuildContext context , int index){
                      return
                     Categories(title: myarr_category[index]['title']?? "", image: myarr_category[index]['image']?? "");
                  })
                
            ),
            Expanded(
              child: Container(
                height: 320,
                padding: EdgeInsets.only(top: 10),
                width: double.infinity,
                child: ListView.builder(
                  itemCount: myarr_product.length,
                  itemBuilder: (context , i){
                  return Product(pro_name: myarr_product[i]['pro_name']!, pro_desc: myarr_product[i]['pro_desc']!, pro_image: myarr_product[i]['pro_image']!);
                }),
              ),
            )
          ],
        )
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedFontSize: 18,
        unselectedFontSize: 15,
        selectedItemColor: AppColor.primaryColor,
        unselectedItemColor: AppColor.grey,
        showSelectedLabels: true,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined,size: 30,),
          label: "الرئيسية"
          ),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_outlined,size: 30,),
          label: "الاشعارات"
          ),
          BottomNavigationBarItem(icon: Icon(Icons.restaurant_menu_outlined,size: 30,),
          label: "العروض"
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline,size: 30,),
          label: "الملف الشخصي"
          ),
        ]),
    );
  }
}
class Product extends StatelessWidget {
  final String? pro_id;
  final String pro_name;
  final String pro_desc;
  final String pro_image;

  const Product({super.key,this.pro_id,required this.pro_name,required this.pro_desc,required this.pro_image});

  @override
  Widget build(BuildContext context) {
    return Container(
              padding: EdgeInsets.symmetric(vertical: 10,),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height/4,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: AssetImage(pro_image))
                    ),
                  ),
                  Text(pro_name,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
                  Text("Details Details Details Details ",style: TextStyle(color: AppColor.grey),),
                ],
              ),
            );
  }
}
class Categories extends StatelessWidget {
  final String title;
  final String image;
  const Categories({super.key, required this.title, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 10),
      child: Column(
        children: [
          Expanded(
            child: Container(
              height: 100,
              width: 100,
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: AppColor.black
              ),
              child: Image.asset(image,fit: BoxFit.cover,height: 80,),
            ),
          ),
          Container(
            padding: EdgeInsets.only(top: 2),
            child: Text(title,style: TextStyle(color: AppColor.black),),
          )
        ],
      ),
    );
  }
}