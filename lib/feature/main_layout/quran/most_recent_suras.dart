
import 'package:flutter/material.dart';
import 'package:islamy_project/core/prefs_manager/most_recent.dart';
import 'package:islamy_project/model/sura_model.dart';

import 'most_recent_item.dart';

class MostRecentSuras extends StatefulWidget {
   MostRecentSuras({super.key});


  @override
  State<MostRecentSuras> createState() => MostRecentSurasState();
}

class MostRecentSurasState extends State<MostRecentSuras> {
  static List<SuraModel>mostRecentSuras=[];
  //
  void fetchMostRecent()async{
    mostRecentSuras =await PrefsManager.getMostRecentSura();
      setState(() {

      });

  }

  @override
  void initState(){
    super.initState();
    fetchMostRecent();

  }

  @override
  Widget build(BuildContext context) {
    return  SizedBox(
      height: 160,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        separatorBuilder: (context, index) => SizedBox(width: 8),
        itemBuilder: (context, index) =>
            MostRecentItem(sura:mostRecentSuras[index],),
        itemCount:mostRecentSuras.length,
      ),
    );
  }
}

