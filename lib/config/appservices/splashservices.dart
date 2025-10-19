



import 'package:flutter/cupertino.dart';
import 'package:pasman/config/route/routeName.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashServices {

  static changescreen(BuildContext context)async{
    var pref = await SharedPreferences.getInstance();
    final user = pref.getString("email");
   await Future.delayed(Duration(seconds: 5),(){
     if(user == null || user.isEmpty){
       Navigator.pushReplacementNamed(context, RouteNames.intro);
     }else{
       Navigator.pushReplacementNamed(context, RouteNames.homescreen);
     }
   });
  }
}