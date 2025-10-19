
// lib/views/homeScreen/homescreen_responsive.dart
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pasman/bloc/encryptedbloc/encryptbloc.dart';
import 'package:pasman/bloc/passwordbloc/passwordbloc.dart';
import 'package:pasman/bloc/profilebloc/profilebloc.dart';
import 'package:pasman/bloc/thmebloc/themecubit.dart';
import 'package:pasman/config/appvallidation/appvallidation.dart';
import 'package:pasman/config/domain/appcolors.dart';
import 'package:pasman/config/route/routeName.dart';
import 'package:pasman/views/homeScreen/drawerScreen.dart';


Widget buildPopup(BuildContext context) {
  return PopupMenuButton<int>(
    color: Colors.white,
    elevation: 6,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    itemBuilder: (context) => [
      buildPopupItem(0, "Settings", CupertinoIcons.settings),
      buildPopupItem(1, "Favorite", Icons.favorite),
      const PopupMenuDivider(),
      buildPopupItem(2, "Encrypt", Icons.lock),
      buildPopupItem(3, "Decrypt", Icons.lock_open),
      const PopupMenuDivider(),
      buildPopupItem(4, "History", Icons.history),
    ],
    onSelected: (value) {
      FocusScope.of(context).unfocus(); // ✅ pehle hi unfocus
      switch (value) {
        case 4:
          Navigator.pushNamed(context, RouteNames.history);
          break;
        case 2:
          Navigator.pushNamed(context, RouteNames.encrypteed);
          break;
        case 3:
          Navigator.pushNamed(context, RouteNames.decrypted);
          break;
        case 1:
          Navigator.pushNamed(context, RouteNames.favorite);
          break;
        case 0:
          Navigator.pushNamed(context, RouteNames.setting);
          break;
      }
    },
    onCanceled: () {
      // ✅ Jab sirf popup dismiss hota hai
      FocusScope.of(context).unfocus();
    },
    child: const Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.0),
      child: Icon(Icons.more_vert, color: Colors.teal),
    ),
  );
}



PopupMenuItem<int> buildPopupItem(int value, String title, IconData icon) {
  return PopupMenuItem<int>(
    value: value,
    child: Row(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.teal.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.all(6),
          child: Icon(icon, size: 18, color: Colors.teal),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(fontFamily: "medium", fontSize: 14),
        ),
      ],
    ),
  );
}

void navigateAndUnfocus(BuildContext context, String routeName) {
  WidgetsBinding.instance.addPostFrameCallback((_) {
    FocusScope.of(context).unfocus();
  });
  Navigator.pushNamed(context, routeName);
}
