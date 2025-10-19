


import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:pasman/bloc/encryptedbloc/encryptbloc.dart';
import 'package:pasman/bloc/imagebloc/imagebloc.dart';
import 'package:pasman/bloc/passwordbloc/passwordbloc.dart';
import 'package:pasman/bloc/profilebloc/profilebloc.dart';
import 'package:pasman/bloc/thmebloc/themecubit.dart';
import 'package:pasman/bloc/thmebloc/themestates.dart';
import 'package:pasman/config/domain/appThemes.dart';
import 'package:pasman/config/route/routeName.dart';
import 'package:pasman/config/route/routes.dart';
import 'package:pasman/data/notificationdata/notificationServices.dart';
import 'package:pasman/data/passworddatabase/passworddatabase.dart';
import 'package:pasman/repository/imagerepository/imagerepo.dart';
import 'package:pasman/repository/passwordrepository/passwordrepo.dart';
import 'package:pasman/views/materialwidget.dart';

import 'data/notificationdata/notificationdatabase.dart';
import 'firebase_options.dart';

GetIt getIt = GetIt.instance;
void main()async{
  injection();
  WidgetsFlutterBinding.ensureInitialized();
  MobileAds.instance.initialize();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  FirebaseMessaging.onMessageOpenedApp.listen((message){
    NotificationDatabase().addLenght();
    NotificationServices().handleNotification(message.data);
  });
  runApp(ProviderScope(child: MyApp()));
}

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  NotificationDatabase().addLenght();
  NotificationServices().handleNotification(message.data);
}


class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(providers: [
      BlocProvider(create: (_)=>ThemeCubit()),
      BlocProvider(create: (_)=>ProfileBloc()),
      BlocProvider(create: (_)=>ImageBloc(getIt())),
      BlocProvider(create: (_)=>EncryptBloc(getIt())),
      BlocProvider(create: (_)=>PasswordBloc())
    ],
        child:buildmaterialwidget());
  }

}

void injection(){
  getIt.registerLazySingleton<ImageRepo>(()=>ImageRepo());
  getIt.registerLazySingleton<PasswordRepo>(()=>PasswordRepo());
  getIt.registerLazySingleton<PasswordDatabase>(()=>PasswordDatabase.instance);
}