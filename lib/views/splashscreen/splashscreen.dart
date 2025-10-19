import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:pasman/config/appservices/splashservices.dart';
import 'package:pasman/data/notificationdata/notificationServices.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  final NotificationServices notificationServices = NotificationServices();

  @override
  void initState() {
    super.initState();
    background();
    notificationServices.getpermission();
    notificationServices.init();
    notificationServices.firebaseInit();
    notificationServices.getToken().then((va)=>print(va));
    notificationServices.firebaseInit();
    SplashServices.changescreen(context);
  }

  background()async{
    await notificationServices.backgroundMessage();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image(
              image: AssetImage("assets/images/pas.png"),
              width: 200,
              height: 200,
            ).animate()
                .fade(duration: 800.ms)
                .scale(delay: 1100.ms),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // "Welcome to" text
          AutoSizeText(
            "Welcome to",
            minFontSize: 25,
            maxFontSize: 30,
            style: TextStyle(fontSize: 25, fontFamily: "medium"),
          ).animate(
            onPlay: (controller) => controller.repeat(reverse: false),
          )
              .fadeIn(duration: 2500.ms) // fade in over 2.5 seconds
              .slideY(begin: 0.5, end: 0, duration: 2500.ms), // slide from bottom

          SizedBox(height: 10),

          // "Password Manager" text
          AutoSizeText(
            "Password Manager",
            minFontSize: 25,
            maxFontSize: 30,
            style: TextStyle(fontSize: 25, fontFamily: "medium"),
          ).animate()
              .fadeIn(duration: 2500.ms, delay: 2500.ms) // fade in after first text
              .slideY(begin: 0.5, end: 0, duration: 2500.ms, delay: 2500.ms),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
