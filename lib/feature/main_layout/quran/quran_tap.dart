import 'package:flutter/material.dart';
import 'package:islamy_project/core/resources/assets_manager.dart';
import 'package:islamy_project/feature/main_layout/quran/most_recent_suras.dart';
import 'package:islamy_project/feature/main_layout/quran/sura_item.dart';
import 'package:islamy_project/model/sura_model.dart';
import '../../../core/resources/color_manager.dart';
import 'most_recent_item.dart';

class QuranTap extends StatefulWidget {
  @override
  State<QuranTap> createState() => _QuranTapState();
}

class _QuranTapState extends State<QuranTap> {
//list علشان اخزن بعد fultter///////////////////////////
  List<SuraModel>filterSura=SuraModel.suras;
  GlobalKey<MostRecentSurasState>mostRecentKey=GlobalKey<MostRecentSurasState>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: double.infinity,
        height: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 40),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AssetsImage.quranBack),
            fit: BoxFit.fill,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Logo
              Container(
                alignment: Alignment.center,
                child: Image.asset(AssetsImage.islamiLogo),
              ),
              SizedBox(height: 20),

              // Search Field
              TextField(
                onChanged: (input){
                  filterSuraListBuSearchKey(input);
                },
                cursorColor:ColorManager.ofWhite ,
                style:  TextStyle(color: ColorManager.ofWhite,fontSize: 18,fontWeight: FontWeight.w400),
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: ColorManager.gold,
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: ColorManager.gold,
                      width: 1,
                    ),
                  ),
                  prefixIcon: ImageIcon(
                    AssetImage(AssetsIcon.quran),
                    color: ColorManager.gold,
                  ),
                  labelText: "Sura Name",
                  labelStyle: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: ColorManager.white,
                  ),
                ),
              ),
              SizedBox(height: 15),

              // Most Recent Label/////
              Container(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Most Recently ",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: ColorManager.white,
                  ),
                ),
              ),
              SizedBox(height: 10),

              // Horizontal List of MostRecentItem***************************////
              //tack pointer or ref////
                MostRecentSuras(key: mostRecentKey,),
              SizedBox(height: 5),

              // Suras List label
              Text(
                "sura List",
                style: TextStyle(
                  color: ColorManager.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 5),

              // ListView of Suras///////
              ListView.separated(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                padding: EdgeInsets.symmetric(vertical: 0),
                separatorBuilder: (context, index) => Divider(
                  indent: 20,
                  endIndent: 20,
                  thickness: 2,
                  color: ColorManager.white,
                ),
                itemBuilder: (context, index) => SuraItem(sura: filterSura[index], mostRecentKey: mostRecentKey,),
                itemCount: filterSura.length,
              ),
            ],
          ),
        ),
      ),
    );
  }
//fun علشان handel search////////////
  void filterSuraListBuSearchKey(String searchKey){
    filterSura=SuraModel.suras.where(
            (sura)=>sura.suraNameAn.toLowerCase().contains(searchKey.toLowerCase())||
             sura.suraNameAr.contains(searchKey)).toList();
         setState(() {
          });
  }

}






