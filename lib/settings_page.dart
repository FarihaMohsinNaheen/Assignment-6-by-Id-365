import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SETTINGS"),
        backgroundColor: Colors.green.shade400,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            // Account Section
            const Text(
              "Account",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ListTile(
              leading: const Icon(Icons.lock, color: Colors.green),
              title: const Text("Change Password"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.person, color: Colors.green),
              title: const Text("Update Profile"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.email, color: Colors.green),
              title: const Text("Add Email"),
              onTap: () {},
            ),

            const SizedBox(height: 30),

            // Notifications Section
            const Text(
              "Notifications",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ListTile(
              leading: const Icon(Icons.email_outlined, color: Colors.green),
              title: const Text("Email Notifications"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.sms, color: Colors.green),
              title: const Text("SMS Alerts"),
              onTap: () {},
            ),

            const SizedBox(height: 30),

            // Theme Section
            const Text(
              "Theme",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ListTile(
              leading: const Icon(Icons.light_mode, color: Colors.green),
              title: const Text("Light / Dark Mode"),
              onTap: () {},
            ),

            const SizedBox(height: 30),

            // Other Section
            const Text(
              "Others",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ListTile(
              leading: const Icon(Icons.language, color: Colors.green),
              title: const Text("Language"),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
