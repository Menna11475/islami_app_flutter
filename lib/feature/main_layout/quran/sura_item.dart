import 'package:flutter/material.dart';
import 'package:islamy_project/core/resources/assets_manager.dart';
import 'package:islamy_project/core/resources/color_manager.dart';
import 'package:islamy_project/core/routes_manager/routes_manager.dart';
import 'package:islamy_project/feature/main_layout/quran/most_recent_suras.dart';
import 'package:islamy_project/feature/sura_details/sura_details.dart';
import 'package:islamy_project/core/prefs_manager/most_recent.dart';
import 'package:islamy_project/model/sura_model.dart';

class SuraItem extends StatelessWidget {
  //لما اعمل منSuraItem object لازم ابعت وmostRecentKey وsura  علشان navigate
    SuraItem({required this.sura,required this.mostRecentKey});
   final SuraModel sura;
   final GlobalKey<MostRecentSurasState> mostRecentKey;

   //object من class SuraModel/////
  @override
  Widget build(BuildContext context) {

    return InkWell(
      onTap: (){
        PrefsManager.saveSuraIndex(sura.suraIndex);

       /// //وانا بعمبل push لازم ابعت object sura and argument الي هو من خلالو اعرف اوصل لل method fetch
        Navigator.pushNamed(context,RoutesManager.suraDetails,
            arguments:SuraDetailsArgument(
                sura: sura,mostRecentKey: mostRecentKey));
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
           Stack(
             alignment: Alignment.center,
             children: [
               Image.asset(AssetsImage.suraNumber),
               Text(sura.suraIndex,style: TextStyle(color: ColorManager.white,fontSize: 15,fontWeight: FontWeight.bold),)
             ],
           ),
            SizedBox(width: 20,),
            Column(
              children: [
                Text(sura.suraNameAn,
                  style: TextStyle(fontWeight: FontWeight.bold,
                      fontSize: 16,color: ColorManager.white),),
                Text(sura.versesNum,
                  style: TextStyle(fontWeight: FontWeight.bold,
                      fontSize: 16,color: ColorManager.white),),

              ],
            ),
            Spacer(),
            Text(sura.suraNameAr,
              style: TextStyle(fontWeight: FontWeight.bold,
                  fontSize: 16,color: ColorManager.white),),
          ],

        ),
      ),

    );
  }
}
  class SuraDetailsArgument{
     SuraModel sura;
     GlobalKey<MostRecentSurasState> mostRecentKey;

     SuraDetailsArgument({
       required this.sura,
       required this.mostRecentKey
  });


  }