



import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pasman/provider/addproviders.dart';
import 'package:provider/provider.dart';

import '../bloc/thmebloc/themecubit.dart';
import '../bloc/thmebloc/themestates.dart';
import '../config/domain/appThemes.dart';
import '../config/route/routeName.dart';
import '../config/route/routes.dart';

Widget buildmaterialwidget(){
  return   MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_)=>AdsProvider())
    ],
    child: BlocBuilder<ThemeCubit,ThemeStatess>(builder: (context,state){
      return MaterialApp(
        title: "password manager",
        debugShowCheckedModeBanner: false,
        theme:state is LightThemeStates?AppThemes.lightThemeData:AppThemes.darkThemeData ,
        initialRoute: RouteNames.splashscreen,
        onGenerateRoute: Routes.onGenerateRoute,
      );
    }),
  );
}