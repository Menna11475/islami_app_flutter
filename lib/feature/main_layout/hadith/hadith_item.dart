import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamy_project/model/hadith_datails.dart';

import '../../../core/resources/assets_manager.dart';
import '../../../core/resources/color_manager.dart';

class HadithItem extends StatefulWidget {
  const HadithItem({super.key,required this.index});
  final int index;


  @override
  State<HadithItem> createState() => _HadithItemState();
}

class _HadithItemState extends State<HadithItem> {
   HadithDetails? hadith;

   @override
  void initState() {
    super.initState();
    loudHadithContent(widget.index);
  }
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.only(bottom: 10),
        height: 650,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(AssetsImage.hadithItemBack)),
          color: ColorManager.gold,
          borderRadius: BorderRadius.circular(16),

        ),

        child:Column(
            children: [
              Stack(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(AssetsImage.suraDetailsLeft,color: ColorManager.blak,),
                      Text(hadith?.title??"",
                        style: TextStyle(color: ColorManager.blak,
                            fontSize: 25,fontWeight: FontWeight.bold),),

                      Image.asset(AssetsImage.suraDetailsRite,color: ColorManager.blak),
                    ],
                  ),
                ],
              ),

              Expanded(
                child:hadith==null? Center(child: CircularProgressIndicator(color: ColorManager.blak,),
                ):SingleChildScrollView(
                  child: Text(hadith!.content,
                   textDirection:TextDirection.rtl,
                   textAlign: TextAlign.center,
                   style: TextStyle(color: ColorManager.blak,
                   fontSize: 18,fontWeight: FontWeight.bold)),
                ),
              ),

                Image.asset(AssetsImage.hadithButtom),


            ]
        ),

      ),
    );
  }

  void loudHadithContent(int index)async{
    String filePath="assets/files/hadith/h$index.txt";
    String fileContent=await rootBundle.loadString(filePath);
    List<String>contentLine=fileContent.trim().split("\n");
    String title=contentLine[0];
    contentLine.removeAt(0);
    String content=contentLine.join();
    await Future.delayed(Duration(seconds: 1));
    hadith=HadithDetails(title: title,content: content);
    setState(() {

    });

  }



}

