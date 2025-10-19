


import 'dart:convert';
import 'dart:math';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:pasman/data/notificationdata/notificationdatabase.dart';

class NotificationServices {
    final FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;
    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

    void getpermission()async{
      NotificationSettings notificationSettings = await firebaseMessaging.requestPermission(
        sound: true,
        provisional: true,
        providesAppNotificationSettings: true,
        criticalAlert: true,
        carPlay: true,
        badge: true,
        announcement: true,
        alert: true
      );
    }

    void init(){
      AndroidInitializationSettings androidInitializationSettings = AndroidInitializationSettings("mipmap/ic_launcher");
      DarwinInitializationSettings darwinInitializationSettings = DarwinInitializationSettings();
      InitializationSettings initializationSettings = InitializationSettings(
        android: androidInitializationSettings,
        iOS: darwinInitializationSettings
      );
     flutterLocalNotificationsPlugin.initialize(
       initializationSettings,
       onDidReceiveNotificationResponse: (NotificationResponse response){
         if(response.payload != null && response.payload!.isEmpty){
           final Map<String,dynamic>mappayload = jsonDecode(response.payload!);
           handleNotification(mappayload);
         }
       }
     );
    }


    Future<String>getToken()async{
      String?token = await firebaseMessaging.getToken();
      return token!;
    }

    void refreashToken(){
      firebaseMessaging.onTokenRefresh.listen((val)=>print(val));
    }


    void firebaseInit(){
      FirebaseMessaging.onMessage.listen((message){
        NotificationDatabase().addLenght();
        NotificationDatabase().addNotification(message);
        showNotification(message);
      });
    }

    Future<void>showNotification(RemoteMessage message)async{
      AndroidNotificationDetails androidNotificationDetails = AndroidNotificationDetails("my_channel_id", "My Channel id",
      icon: "mipmap/ic_launcher",importance: Importance.high,priority: Priority.high);
      DarwinNotificationDetails darwinNotificationDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentBanner: true,
        presentSound: true
      );
      NotificationDetails notificationDetails = NotificationDetails(
        android: androidNotificationDetails,
        iOS: darwinNotificationDetails
      );

      String payload = jsonEncode(message.data);
      final id = Random().nextInt(10000);
      flutterLocalNotificationsPlugin.show(
          id,
          message.notification!.title,
          message.notification!.body,
          notificationDetails,
        payload: payload
      );
    }

    Future<void>handleNotification(Map<String,dynamic>payload)async{
      if(payload["next"] == "message"){}
    }

    Future<void>backgroundMessage()async{
      RemoteMessage? message = await firebaseMessaging.getInitialMessage();
      if(message != null){
        NotificationDatabase().addLenght();
        NotificationDatabase().addNotification(message);

        handleNotification(message.data);
      }
    }
}