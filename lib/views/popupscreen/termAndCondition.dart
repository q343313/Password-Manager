import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TermsAndConditionsPage extends StatelessWidget {
  const TermsAndConditionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Terms & Conditions"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: Container(
          padding: const EdgeInsets.all(16.0),
          child: Scrollbar(
            thumbVisibility: true,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Heading
                  Text(
                    "Welcome to Pasman",
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.primary,
                      fontFamily: "heading",
                    ),
                  ),
                  const SizedBox(height: 12),
                  buildSubtitle(
                      "Please read these Terms & Conditions carefully before using the Pasman app. "
                          "By using our services, you agree to follow these terms to ensure your data remains secure."),
                  const SizedBox(height: 24),

                  buildSectionHeading("1. Account & Security"),
                  const SizedBox(height: 8),
                  buildSubtitle(
                      "• You must create your account with accurate information.\n"
                          "• Protect your master password and unlock credentials at all times.\n"
                          "• Pasman is not responsible for unauthorized access due to compromised credentials."),
                  const SizedBox(height: 24),

                  buildSectionHeading("2. Password Storage"),
                  const SizedBox(height: 8),
                  buildSubtitle(
                      "• All passwords are encrypted locally using strong encryption.\n"
                          "• Pasman never stores your decrypted passwords on any server.\n"
                          "• You are responsible for maintaining backup copies of your data."),

                  const SizedBox(height: 24),
                  buildSectionHeading("3. Favorites & Data Management"),
                  const SizedBox(height: 8),
                  buildSubtitle(
                      "• You can mark passwords as favorites for easy access.\n"
                          "• Deleted passwords cannot be recovered unless backed up.\n"
                          "• Ensure you manage your sensitive information responsibly."),

                  const SizedBox(height: 24),
                  buildSectionHeading("4. User Conduct"),
                  const SizedBox(height: 8),
                  buildSubtitle(
                      "• Respect the security and privacy of others.\n"
                          "• Do not use Pasman to store or share illegal content.\n"
                          "• Any misuse may result in restriction of your account."),

                  const SizedBox(height: 24),
                  buildSectionHeading("5. Updates to Terms"),
                  const SizedBox(height: 8),
                  buildSubtitle(
                      "• Pasman may update these Terms at any time to enhance security or features.\n"
                          "• Continued use of the app after updates indicates your acceptance."),

                  const SizedBox(height: 24),
                  buildSectionHeading("6. Contact & Support"),
                  const SizedBox(height: 8),
                  buildSubtitle(
                      'For questions regarding these Terms & Conditions or support, please contact us at: '
                          '\nEmail: talhaafridishah@gmail.com'
                          '\nPhone: +923182586785'),

                  const SizedBox(height: 32),
                  buildAcceptButton(context),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------- Widgets ----------------------

Widget buildSectionHeading(String text) {
  return AutoSizeText(
    text,
    style: const TextStyle(
      fontFamily: "medium",
      fontSize: 18,
      color: Colors.teal,
    ),
  );
}

Widget buildSubtitle(String text) {
  return AutoSizeText(
    text,
    style: const TextStyle(
      fontFamily: "regular",
      fontSize: 14,
      height: 1.5,
      color: Colors.black87,
    ),
  );
}

Widget buildAcceptButton(BuildContext context) {
  return Center(
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: Colors.teal,
        elevation: 2,
      ),
      onPressed: () {
        Navigator.pop(context);
      },
      child: const Text(
        "Accept & Continue",
        style: TextStyle(
          fontSize: 16,
          color: Colors.white,
          fontFamily: "title",
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}
