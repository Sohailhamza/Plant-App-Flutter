import 'package:flutter/material.dart';

import '../pages/Colors.dart';

class Tile1 extends StatelessWidget {
   Tile1({
    super.key,
    required this.ImagePath,
    required this.Price,
    required this.Name,
    required this.Country

  });

  String ImagePath;
  String Price;
  String Name;
  String Country;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
                blurRadius: 20,
                offset: Offset(0, 5),
                color: MainColor.withOpacity(0.2)
            )
          ],
          color: Colors.white,
          borderRadius: BorderRadius.circular(13)
      ),
      height: 250,
      width: 160,
      // color: Colors.blue,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 180,
            width: 180,
            decoration: BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.cover,
                  image:
                  AssetImage(ImagePath)),
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10), topRight: Radius.circular(10)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 2.0, right: 5, top: 10),
            child: Row(
              children: [
                Text(Name,style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),),
                Spacer(),
                Text(Price,style: TextStyle(
                    color: MainColor
                ),),

              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 2.0,top: 5),
            child: Text(Country,style: TextStyle(
                color: MainColor.withOpacity(0.4)
            ),),
          )
        ],
      ),
    );
  }
}
