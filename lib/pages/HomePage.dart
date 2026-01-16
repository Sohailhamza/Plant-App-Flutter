import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:plant_app/pages/Colors.dart';

import '../Widgets/Tile1.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});






  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        bottomNavigationBar: BottomNavigationBar(items: [
          BottomNavigationBarItem(icon: Image.asset("assets/icons/flower.png"),label: ""),
          BottomNavigationBarItem(icon: Image.asset("assets/icons/heart-icon.png"),label: ""),
          BottomNavigationBarItem(icon: Image.asset("assets/icons/user-icon.png"),label: ""),
        ]),
        resizeToAvoidBottomInset: false,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(40),
                      bottomRight: Radius.circular(40),
                    ),
                    child: Container(
                      height: 210,
                      width: double.maxFinite,
                      color: MainColor,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 40.0,left: 10),
                    child: Image.asset("assets/icons/menu.png"),
                  ),
                  // SizedBox(height: 140),
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 70.0,
                      left: 20,
                      right: 20,
                    ),
                    child: Row(
                      children: [
                        Text(
                          "Hi Uishoppy!",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Spacer(),
                        Image.asset("assets/images/logo.png"),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 180.0,
                      left: 20,
                      right: 20,
                    ),
                    child: Container(
                      height: 60,
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: MainColor.withOpacity(0.3), // shadow color
                            blurRadius: 15,   // shadow softness
                            spreadRadius: 1,
                            offset: Offset(0, 10), // 👈 neeche shadow
                          ),
                        ],
                      ),
                      child: TextFormField(
                        decoration: InputDecoration(
                          suffixIcon: Padding(
                            padding: const EdgeInsets.only(right: 10.0),
                            child: Icon(
                              Icons.search_outlined,
                              color: MainColor.withOpacity(0.4),
                              size: 30,
                            ),
                          ),
                          hintText: "Search",
                          hintStyle: TextStyle(
                            color: MainColor.withOpacity(0.5),
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 22,
                            horizontal: 20,
                          ),
                        ),
                      ),
                    ),
                  ),
          
                ],
              ),
              SizedBox(
                height: 40
              ),
          
              Padding(
                padding: const EdgeInsets.only(left: 20.0, right: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text("Recommended",style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),),
                        Spacer(),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            height: 30,
                            width: 70,
                            color: MainColor,
                            child: Center(
                              child: Text(
                                "More",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold
                                ),),
                            ),
                          ),
                        )
                      ],
                    ),
          
                    SizedBox(height: 20,),
          
          
                    Container(
                      width: double.maxFinite,
                      height: 290,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          Tile1(ImagePath: "assets/images/image_1.png", Price: "\$400", Name: "SAMANTAHA", Country: "RUSSIA"),
                          SizedBox(
                            width: 20,
                          ),
                          Tile1(ImagePath: "assets/images/image_2.png", Price: "\$540", Name: "ANGELICA", Country: "RUSSIA"),
                          SizedBox(
                            width: 20,
                          ),
                          Tile1(ImagePath: "assets/images/image_3.png", Price: "\$400", Name: "SAMANTAHA", Country: "RUSSIA"),
          
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),

                    Row(
                      children: [
                        Text("Featured Plants",style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),),
                        Spacer(),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            height: 30,
                            width: 70,
                            color: MainColor,
                            child: Center(
                              child: Text(
                                "More",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold
                                ),),
                            ),
                          ),
                        )
                      ],
                    ),

                    SizedBox(
                      height: 20,
                    ),
                    Container(
                      height: 200,
                      width: double.maxFinite,
                      // color: Colors.green,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          Container(
                            height: 20,
                            width: 270,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.red,
                              image: DecorationImage(
                                fit: BoxFit.cover,
                                  image: AssetImage(
                                      "assets/images/bottom_img_1.png"))
                            ),
                          ),
                          SizedBox(width: 10,),
                          Container(
                            height: 20,
                            width: 270,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.red,
                                image: DecorationImage(
                                    fit: BoxFit.cover,
                                    image: AssetImage(
                                        "assets/images/bottom_img_2.png"))
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
