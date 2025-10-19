

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pasman/config/route/routeName.dart';
import 'package:pasman/views/homeScreen/homescreen.dart';
import 'package:pasman/views/introductionScreen/introductionScreen.dart';
import 'package:pasman/views/popupscreen/aboutAppScreen.dart';
import 'package:pasman/views/popupscreen/deryptedScreen.dart';
import 'package:pasman/views/popupscreen/encryptedScreen.dart';
import 'package:pasman/views/popupscreen/favoriteScreen.dart';
import 'package:pasman/views/popupscreen/historyScreen.dart';
import 'package:pasman/views/popupscreen/privacyPolicyScreen.dart';
import 'package:pasman/views/popupscreen/settingScreen.dart';
import 'package:pasman/views/popupscreen/termAndCondition.dart';
import 'package:pasman/views/profileScreen/profileScreen.dart';
import 'package:pasman/views/splashscreen/splashscreen.dart';

class Routes {
  
  static Route<dynamic>onGenerateRoute(RouteSettings setting){
    switch(setting.name){
      case RouteNames.splashscreen:
        return MaterialPageRoute(builder: (_)=>Splashscreen());
      case RouteNames.profilescreen:
        return MaterialPageRoute(builder: (_)=>ProfessionalProfileScreen());
      case RouteNames.history:
        return MaterialPageRoute(builder: (_)=>Historyscreen());
      case RouteNames.encrypteed:
        return MaterialPageRoute(builder: (_)=>Encryptedscreen());
      case RouteNames.decrypted:
        return MaterialPageRoute(builder: (_)=>Deryptedscreen());

      case RouteNames.favorite:
        return MaterialPageRoute(builder: (_)=>Favoritescreen());
      case RouteNames.setting:
        return MaterialPageRoute(builder: (_)=>SettingsScreen());
      case RouteNames.homescreen:
        return MaterialPageRoute(builder: (_)=>Homescreen());
      case RouteNames.policy:
        return MaterialPageRoute(builder: (_)=>PrivacyPolicyScreen());
      case RouteNames.terms:
        return MaterialPageRoute(builder: (_)=>TermsAndConditionsPage());
      case RouteNames.aboutapp:
        return MaterialPageRoute(builder: (_)=>AboutAppScreen());

      case RouteNames.intro:
        return MaterialPageRoute(builder: (_)=>IntroScreens());
      case _:
        return MaterialPageRoute(builder: (_){
          return Scaffold(
            body: Center(
              child: Text("No Route Found",style: TextStyle(fontFamily: "medium"),),
            ),
          );
        });
    }
  }
  
}