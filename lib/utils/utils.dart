


import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';

class AppUtils {

  static Customsnackbar({
    required String title,
    required String message,
    required BuildContext context,
    required ContentType contentType
}){
    return ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: AwesomeSnackbarContent(
        title: title,
        message: message,
        contentType: contentType
    )));
  }

}