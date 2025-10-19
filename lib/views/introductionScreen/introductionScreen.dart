import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:pasman/allpaths.dart';

class IntroScreens extends StatelessWidget {
  IntroScreens({super.key});

  final introKey = GlobalKey<IntroductionScreenState>();

  // Common styles
  final TextStyle titleStyle = const TextStyle(
    fontSize: 24,
    fontFamily: "medium",
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );

  final TextStyle bodyStyle = const TextStyle(
    fontSize: 16,
    fontFamily: "medium",
    color: Colors.white70,
    height: 1.4,
  );

  PageDecoration _pageDecoration(List<Color> gradient) {
    return PageDecoration(
      titleTextStyle: titleStyle,
      bodyTextStyle: bodyStyle,
      imagePadding: const EdgeInsets.only(top: 60),
      bodyPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      pageColor: null,
      boxDecoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
    );
  }

  /// Builds a PageViewModel with a custom layout for content and image.
  PageViewModel _buildContentPage({
    required String imagePath,
    required String title,
    required String body,
    required PageDecoration decoration,
  }) {
    return PageViewModel(
      image: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2), // Subtle translucent background
          shape: BoxShape.circle,
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Image.asset(imagePath, width: 220, height: 220),
      ),
      title: title,
      body: body,
      decoration: decoration,
    );
  }

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      key: introKey,
      globalBackgroundColor: Colors.blue.shade400,
      allowImplicitScrolling: true,
      autoScrollDuration: 3500,
      infiniteAutoScroll: true,

      // Pages
      pages: [
        _buildContentPage(
          imagePath: "assets/images/pngegg.png",
          title: "All Your Passwords, One Safe Place",
          body:
          "Store and organize your passwords with military-grade encryption. Only you have access.",
          decoration: _pageDecoration([const Color(0xFF00BFA6), const Color(0xFF1565C0)]),
        ),
        _buildContentPage(
          imagePath: "assets/images/pngegg (15).png",
          title: "Instant Unlock",
          body:
          "Access your vault instantly with biometrics or a master password — no more forgetting.",
          decoration: _pageDecoration([const Color(0xFF6A11CB), const Color(0xFF2575FC)]),
        ),
        _buildContentPage(
          imagePath: "assets/images/pngegg (16).png",
          title: "Your Data, Your Control",
          body:
          "We never store your data on the cloud. Everything stays encrypted safely on your device.",
          decoration: _pageDecoration([const Color(0xFF11998E), const Color(0xFF38EF7D)]),
        ),
      ],

      // Navigation
      onDone: () =>
          Navigator.pushReplacementNamed(context, RouteNames.profilescreen),
      onSkip: () =>
          Navigator.pushReplacementNamed(context, RouteNames.profilescreen),
      showSkipButton: true,

      // Buttons
      skip: const Text(
        "Skip",
        style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: Colors.white,
            fontFamily: "medium"
        ),
      ),
      next: const Icon(Icons.arrow_forward_ios, color: Colors.white),
      done: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF11998E), Color(0xFF38EF7D)],
          ),
          borderRadius: BorderRadius.circular(25),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: const Text(
          "Get Started",
          style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14, // Increased font size for better readability
              fontFamily: "medium"
          ),
        ),
      ),

      // Dots
      dotsDecorator: DotsDecorator(
        size: const Size(10, 10),
        color: Colors.white54,
        activeSize: const Size(28, 10),
        activeColor: Colors.white,
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25.0),
        ),
      ),

      curve: Curves.fastLinearToSlowEaseIn,
      controlsMargin: const EdgeInsets.all(16),
      controlsPadding:
      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
    );
  }
}