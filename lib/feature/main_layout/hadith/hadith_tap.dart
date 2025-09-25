
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/widgets.dart';
import 'package:islamy_project/core/resources/assets_manager.dart';
import 'package:islamy_project/core/resources/color_manager.dart';

import 'hadith_item.dart';

class HadithTap extends StatelessWidget {
  const HadithTap({super.key});





  @override
  Widget build(BuildContext context) {
    return Container(
      decoration:BoxDecoration(
        image: DecorationImage(image: AssetImage(AssetsImage.hadithBack,),
            fit:BoxFit.fill
        )
      ) ,
      child: Column(
        crossAxisAlignment:CrossAxisAlignment.stretch,

        children: [
          Image.asset(AssetsImage.islamiLogo),
          SizedBox(height: 20,),
          //HadithItem(),
          CarouselSlider(
            options: CarouselOptions(height: 600.0,
             enlargeCenterPage: true,
              enlargeFactor: 0.2,
              viewportFraction:0.9,

            ),
            items: List.generate(50, (index)=>index+1).map((index) {
              return HadithItem(index: index,);
            }).toList(),
          )

        ],
      ),
    );
  }
}

