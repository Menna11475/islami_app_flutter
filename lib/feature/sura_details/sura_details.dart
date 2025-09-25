


import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamy_project/core/resources/assets_manager.dart';
import 'package:islamy_project/core/resources/color_manager.dart';
import 'package:islamy_project/model/sura_model.dart';

import '../main_layout/quran/sura_item.dart';

class SuraDetails extends StatefulWidget {
     SuraDetails({super.key});

  @override
  State<SuraDetails> createState() => _SuraDetailsState();
}

class _SuraDetailsState extends State<SuraDetails> {
  //عباره عن object نSuraModel /////////
  //تستقبل مني sura and mostRecentKey/من نوع SuraDetailsArgument
  late SuraDetailsArgument suraArgument;
  String suraContent=" ";

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    suraArgument =ModalRoute.of(context)?.settings.arguments as SuraDetailsArgument;
    loadSuraContent(suraArgument.sura.suraIndex);
  }
  /////call in end widget///////////////////////
  @override
  void dispose(){
    super.dispose();
    suraArgument .mostRecentKey.currentState?.fetchMostRecent();
 }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.blak,
      appBar: AppBar(
        backgroundColor: ColorManager.blak,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back),
         color: ColorManager.gold,
        ),
        title: Container(
            alignment: Alignment.center,
            child: Text(suraArgument.sura.suraNameAn,style: TextStyle(color: ColorManager.gold),)),

      ),

      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
           Image.asset(AssetsImage.suraDetailsLeft),
           Text(suraArgument.sura.suraNameAr,
             style: TextStyle(color: ColorManager.gold,fontWeight:FontWeight.bold,fontSize: 20) ,),
           Image.asset(AssetsImage.suraDetailsRite),
            ],
          ),
          //sura content////
          Expanded(
           child:suraContent.isEmpty?
           Center(child: CircularProgressIndicator(color: ColorManager.gold,)) :
            ListView(
              children:[
                Text(
                  textDirection:TextDirection.rtl,
                  textAlign: TextAlign.center,
                  suraContent,
                  style: TextStyle(color: ColorManager.gold,
                      fontWeight:FontWeight.bold,fontSize: 25) ,),
              ]
            ),



    ),



        ],
      ) ,

    );
  }

  void loadSuraContent(String suraIndex)async{
   String filePath="assets/files/sura/$suraIndex.txt";
   String fileContent=  await rootBundle.loadString(filePath);
   await Future.delayed(Duration(seconds: 1));
   List<String> suraLine =fileContent.trim().split("\n");
   for(int i=0;i<suraLine.length;i++){
     suraLine [i]+="[${i+1}]";
   }
   suraContent=suraLine.join();
   setState(() {

    });

  }


}
