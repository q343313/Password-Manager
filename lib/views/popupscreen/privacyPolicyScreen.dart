import 'package:flutter/material.dart';
import 'package:auto_size_text/auto_size_text.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Privacy Policy"),
        centerTitle: true,
      ),
      body: Scrollbar(
        thumbVisibility: true,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AutoSizeText(
                "Privacy Policy",
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                  fontFamily: "heading",
                ),
              ),
              const SizedBox(height: 12),
              buildSubtitle(
                  "At Pasman, your privacy and password security are our top priorities. "
                      "This Privacy Policy explains how we collect, store, and protect your data."),

              const SizedBox(height: 24),
              buildSection(
                title: "1. Information We Collect",
                content:
                "We collect minimal information necessary to manage your passwords securely, "
                    "including account details, encrypted password entries, and optional metadata.",
              ),
              buildSection(
                title: "2. Data Encryption & Storage",
                content:
                "All your passwords are encrypted locally on your device. "
                    "Pasman never stores your decrypted passwords on any server. "
                    "Only encrypted data is saved securely.",
              ),
              buildSection(
                title: "3. Favorites & Local Management",
                content:
                "You can mark passwords as favorites for quick access. "
                    "All data management happens locally, and deleted entries cannot be recovered unless backed up.",
              ),
              buildSection(
                title: "4. Security Measures",
                content:
                "We use strong encryption algorithms and follow best security practices. "
                    "However, no system can guarantee absolute security. "
                    "Keep your master password private and safe.",
              ),
              buildSection(
                title: "5. Your Rights",
                content:
                "You can update, delete, or export your password data at any time within the app. "
                    "Your data belongs to you, and we respect your control over it.",
              ),
              buildSection(
                title: "6. Changes to This Policy",
                content:
                "We may update our Privacy Policy to enhance security or add features. "
                    "Using the app after changes means you accept the updated policy.",
              ),
              buildSection(
                title: "7. Contact & Support",
                content:
                "For questions about your privacy or security, contact us at:\n"
                    "Email: support@pasman.com\nPhone: +92 318 2586785",
              ),

              const SizedBox(height: 32),
              Center(
                child: Text(
                  "Last Updated: September 2025",
                  style: TextStyle(
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                    color: Colors.grey.shade600,
                    fontFamily: "body_c",
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- Widgets ----------------
  Widget buildSection({required String title, required String content}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AutoSizeText(
            title,
            style: const TextStyle(
              fontFamily: "medium",
              fontSize: 16,
              color: Colors.teal,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          AutoSizeText(
            content,
            style: const TextStyle(
              fontFamily: "regular",
              fontSize: 14,
              height: 1.5,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSubtitle(String text) {
    return AutoSizeText(
      text,
      style: const TextStyle(
        fontFamily: "regular",
        fontSize: 14,
        height: 1.6,
        color: Colors.black87,
      ),
    );
  }
}
