

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../provider/firebaserepo.dart';
import '../../views/homeScreen/notifiationScreens.dart';

Widget buildnotificationButton(){
  return Consumer(builder: (context,ref,_){
    final newdata  = ref.watch(firebasedata);
    return newdata.when(data: (value){
      final lenght = value.docs[0];
      final count = lenght["len"];
      print(count);
      if(count == 0){
        return IconButton(onPressed: ()=>Navigator.push(context, MaterialPageRoute(builder: (context)=>Notifiationscreens())), icon: Icon(Icons.notifications));
      }else{
        return Stack(
          children: [
            IconButton(onPressed: ()=>Navigator.push(context, MaterialPageRoute(builder: (context)=>Notifiationscreens())), icon: Icon(Icons.notifications)),
            Positioned(
                top: 0,
                right: 2,
                child: CircleAvatar(
                  radius: 11,
                  backgroundColor: Colors.teal,
                  child: AutoSizeText(count.toString(),style: TextStyle(fontFamily: "regular",fontSize: 10,color: Colors.white),),
                ))
          ],
        );
      }
    },
        error: (error,err)=>AutoSizeText(error.toString()),
        loading: ()=>IconButton(
            onPressed: ()=>Navigator.push(context, MaterialPageRoute(builder: (context)=>Notifiationscreens())),
            icon: Icon(Icons.notifications)));
  });
}