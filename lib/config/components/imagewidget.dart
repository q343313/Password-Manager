







import 'dart:io';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pasman/bloc/imagebloc/imagebloc.dart';

import '../domain/appcolors.dart';


class CustomImageWidget extends StatelessWidget {
  final String image;
  const CustomImageWidget({super.key,this.image = ""});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(
          radius: 70,
          backgroundColor: Colors.black12,
          backgroundImage: image != "" && image.isNotEmpty?FileImage(File(image)):null,
          child: image == "" || image.isEmpty?
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.camera_alt),
                Text("Add Profile",style: TextStyle(fontFamily: "regular",fontSize: 17),)
              ],
            ),
          ):null,
        ),
        Positioned(
            bottom: 0,
            right: 0,
            child: CircleAvatar(
              backgroundColor: Theme.of(context).brightness == Brightness.dark
                  ? AppColors.scaffoldlightmode
                  : AppColors.scaffolddarkmode,
              child: Icon(Icons.camera_alt,color:  Theme.of(context).brightness == Brightness.dark
                  ? AppColors.scaffolddarkmode
                  : AppColors.scaffoldlightmode,),
            ))
      ],
    );
  }
}


Future<void>imagepickerwidget(BuildContext context,){
  return showModalBottomSheet(context: context,
      builder: (context){
        return Container(
          width: double.infinity,
          height: 179,
          child: Column(
            children: [
              customlisttile(context, (){
                context.read<ImageBloc>().add(GalleryCapture());
                Navigator.pop(context);
              }, "Gallery", Icon(Icons.library_add)),
              customlisttile(context, (){
                context.read<ImageBloc>().add(GalleryCapture());
                Navigator.pop(context);
              }, "Camera", Icon(Icons.camera)),
              customlisttile(context, (){
                context.read<ImageBloc>().add(GalleryCapture());
                Navigator.pop(context);

              }, "Delete", Icon(Icons.delete,color: Colors.red,)),
            ],
          ),
        );
      });
}

Widget customlisttile(BuildContext context,VoidCallback callback,String title,Icon icon){
  return ListTile(
    title: AutoSizeText(title,style: TextStyle(fontFamily: "medium",fontSize: 17),),
    leading: icon,
    onTap: callback,
  );
}