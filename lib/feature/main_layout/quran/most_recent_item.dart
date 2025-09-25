



import 'package:flutter/material.dart';
import 'package:islamy_project/core/resources/assets_manager.dart';
import 'package:islamy_project/core/resources/color_manager.dart';
import 'package:islamy_project/model/sura_model.dart';

class MostRecentItem extends StatelessWidget {
   MostRecentItem({super.key ,required this.sura});
  SuraModel sura;



  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ColorManager.gold,
        borderRadius: BorderRadius.circular(10),


      ),
      child: Row(
        children: [
          Column(
          mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(sura.suraNameAn,
                style: TextStyle(fontWeight: FontWeight.bold,
                    fontSize: 18,color: ColorManager.blak),),
              Text(sura.suraNameAr,
                style: TextStyle(fontWeight: FontWeight.bold,
                    fontSize: 18,color: ColorManager.blak),),
              Text("${sura.versesNum} Verses  ",
                style: TextStyle(fontWeight: FontWeight.bold,
                    fontSize: 15,color: ColorManager.blak),),

            ],
          ),
          Spacer(),
          Image.asset(AssetsImage.mostRecent,width: 150,height: 150,),
        ],
      ),
    );
  }
}
