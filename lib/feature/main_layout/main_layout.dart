import 'package:flutter/material.dart';
import 'package:islamy_project/core/resources/assets_manager.dart';
import 'package:islamy_project/core/resources/color_manager.dart';
import 'package:islamy_project/feature/main_layout/hadith/hadith_tap.dart';
import 'package:islamy_project/feature/main_layout/quran/quran_tap.dart';
import 'package:islamy_project/feature/main_layout/radio/radio_tap.dart';
import 'package:islamy_project/feature/main_layout/sebha/sebha_tap.dart';
import 'package:islamy_project/feature/main_layout/time/time_tap.dart'; // تأكدي انه موجود

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int selectIndex = 0;

  List<Widget> taps = [
    QuranTap(),
    HadithTap(),
    SebhaTap(),
    RadioTap(),
    TimeTap(),
  ];

    @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.blak,
   //
      body: taps[selectIndex],

      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

/// function build ButtonNavigationBar  return widget =====>button ///
  Widget _buildBottomNavigationBar(){
    return BottomNavigationBar(
      currentIndex: selectIndex,
      onTap: _onTap,
      backgroundColor: ColorManager.gold,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: ColorManager.white,
      unselectedItemColor: ColorManager.blak,
      items: [
        BottomNavigationBarItem(
            icon:_buildIcon(icon:AssetsIcon.quran,isSelected:selectIndex==0 ), label: "quran"),
        BottomNavigationBarItem(
            icon: _buildIcon(icon: AssetsIcon.hadith, isSelected: selectIndex==1), label: "hadith"),
        BottomNavigationBarItem(
            icon: _buildIcon(icon: AssetsIcon.sebhaButtom, isSelected: selectIndex==2), label: "sebha"),
        BottomNavigationBarItem(
            icon: _buildIcon(icon: AssetsIcon.radio, isSelected: selectIndex==3), label: "radio"),
        BottomNavigationBarItem(
            icon:_buildIcon(icon: AssetsIcon.time, isSelected: selectIndex==4), label: "time"),
      ],
    );
  }

//shape container tap when select ////////////////////////
Widget _buildIcon({required String icon, required bool isSelected}) {
  return isSelected
      ? Container(
    padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 20),
    decoration: BoxDecoration(
      color: ColorManager.blak.withOpacity(0.6),
      borderRadius: BorderRadius.circular(12),
    ),
    child: ImageIcon(AssetImage(icon)),
  )
      : ImageIcon(AssetImage(icon));
}

//////update indexSelected//////////
 void _onTap(int index){
      setState(() {
        selectIndex=index;
      });

 }




}
