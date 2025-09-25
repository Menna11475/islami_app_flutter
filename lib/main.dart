


import 'package:flutter/material.dart';

import 'core/routes_manager/routes_manager.dart';

void main(){

 runApp(IslamiApp());
}

class IslamiApp extends StatelessWidget{



  @override
  Widget build(BuildContext context) {
     return MaterialApp(
     debugShowCheckedModeBanner:false ,
     routes: RoutesManager.routes,
       initialRoute: RoutesManager.splash,
     );
  }
}


