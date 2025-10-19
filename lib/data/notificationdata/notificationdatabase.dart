


import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationDatabase {

  final colllection = FirebaseFirestore.instance.collection("notification");
  final colllection2 = FirebaseFirestore.instance.collection("count");

  void addNotification(RemoteMessage message)async{
   String  time = "${message.sentTime!.day}-${message.sentTime!.month}-${message.sentTime!.year}";
    await colllection.add({
      "title":message.notification!.title.toString(),
      "body":message.notification!.body,
      "data":message.data,
      "time":time
    });
  }

  void addLenght()async{
    final count = await colllection2.doc("length").get();
    final number = count.data()!["len"];
    await colllection2.doc("length").update({"len":number + 1});
  }

  void DeleteLenght()async{
    await colllection2.doc("length").update({"len":0});
  }

  void deleteNotification(String id)async{
    await colllection.doc(id).delete();
  }
}