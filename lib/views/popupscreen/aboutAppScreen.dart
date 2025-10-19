import 'package:flutter/material.dart';

class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About PasMan"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [

            // 🔹 App Logo
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.teal.shade50,
                backgroundImage: AssetImage("assets/images/pas.png"),
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 App Name
            const Center(
              child: Text(
                "PasMan",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, fontFamily: "medium"),
              ),
            ),
            const SizedBox(height: 6),
            const Center(
              child: Text(
                "Secure Password Manager",
                style: TextStyle(fontSize: 14, color: Colors.grey, fontFamily: "medium"),
              ),
            ),

            const SizedBox(height: 20),
            const Divider(),

            // 🔹 About Description
            const Text(
              "About PasMan",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: "medium"),
            ),
            const SizedBox(height: 10),
            const Text(
              "PasMan is a secure and easy-to-use password manager. "
                  "It helps you store, organize, and encrypt your passwords safely. "
                  "Access all your accounts with one master password and ensure your data is always protected.",
              style: TextStyle(fontSize: 14, height: 1.6, fontFamily: "regular"),
            ),

            const SizedBox(height: 20),

            // 🔹 Key Features
            const Text(
              "Key Features",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: "medium"),
            ),
            const SizedBox(height: 10),
            _buildFeatureItem(Icons.lock, "Securely store encrypted passwords."),
            _buildFeatureItem(Icons.favorite, "Mark your most important accounts as favorites."),
            _buildFeatureItem(Icons.search, "Quick search across all saved passwords."),
            _buildFeatureItem(Icons.copy, "Easily copy passwords to clipboard."),
            _buildFeatureItem(Icons.sync, "Sync across devices (coming soon)."),

            const SizedBox(height: 20),
            const Divider(),

            // 🔹 Developer Info
            const Text(
              "Developer Info",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: "medium"),
            ),
            const SizedBox(height: 10),
            const ListTile(
              leading: Icon(Icons.code, color: Colors.teal),
              title: Text("Developed by", style: TextStyle(fontFamily: "medium", fontSize: 15)),
              subtitle: Text("Talha Afridi", style: TextStyle(fontFamily: "medium", fontSize: 14, color: Colors.teal)),
            ),
            const ListTile(
              leading: Icon(Icons.email, color: Colors.teal),
              title: Text("Contact", style: TextStyle(fontFamily: "medium", fontSize: 15)),
              subtitle: Text("talhaafridishah@gmail.com", style: TextStyle(fontFamily: "medium", fontSize: 14, color: Colors.teal)),
            ),

            const SizedBox(height: 30),

            // 🔹 Version
            Center(
              child: Text(
                "App Version 1.0.0",
                style: TextStyle(color: Colors.grey.shade600, fontSize: 14, fontFamily: "medium"),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // reusable widget for features
  static Widget _buildFeatureItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.teal),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 15, fontFamily: "regular"))),
        ],
      ),
    );
  }
}
