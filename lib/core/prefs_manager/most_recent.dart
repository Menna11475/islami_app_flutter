

import 'package:islamy_project/model/sura_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsManager{

 static Future<void>saveSuraIndex(String suraIndex) async {
  SharedPreferences prefs= await SharedPreferences.getInstance();
  List<String> mostRecentSuras=prefs.getStringList("most_recent_sura")??[];
  mostRecentSuras.add(suraIndex);
  prefs.setStringList("most_recent_sura",mostRecentSuras );
 }




static Future<List<SuraModel>> getMostRecentSura()async{
 SharedPreferences prefs= await SharedPreferences.getInstance();
 List<String> mostRecentSurasIndex=prefs.getStringList("most_recent_sura")??[];
 List<SuraModel> mostRecentSuras=[];

  for(int i=0;i<mostRecentSurasIndex.length;i++){
   int index=int.parse(mostRecentSurasIndex[i]);
   SuraModel suraModel=SuraModel.suras[index-1];
   mostRecentSuras.add(suraModel);
  }
     return mostRecentSuras.reversed.toList();
}



  /*
 static List<SuraModel>mostRecentSuras=[];

  static void addMostRecent(SuraModel suraModel){
       mostRecentSuras.add(suraModel);
  }

  static List<SuraModel> getMostRecent(){
     return mostRecentSuras;

  }
 */



}