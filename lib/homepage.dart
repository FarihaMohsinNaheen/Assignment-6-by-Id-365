import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: Homepage()));
}

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("HOMEPAGE"),
        backgroundColor: Colors.green.shade400,
        foregroundColor: Colors.green.shade900,
        leading: const Icon(Icons.home),
      ),
      endDrawer: Drawer(
        child: ListView(
          children: [
            const SizedBox(height: 20),
            Center(
              child: CircleAvatar(
                radius: 35,
                backgroundColor: Colors.green.shade400,
                child: Icon(Icons.person, size: 40, color: Colors.white),
              ),
            ),
            const SizedBox(height: 10),
            const Center(
              child: Text(
                "Fariha Naheen",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const Center(
              child: Text(
                "fariha123@gmail.com",
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
            ),
            const SizedBox(height: 20),
            const Divider(),

            // HOMEPAGE LIST TILE
            ListTile(
              onTap: () {},
              leading: const Icon(Icons.home),
              title: const Text("Homepage"),
            ),

            const Divider(),

            // ✅ FIXED PROFILE LIST TILE
            ListTile(
              onTap: () {},
              leading: const Icon(Icons.person),
              title: const Text("Profile"),
            ),

            const Divider(),

            ListTile(
              onTap: () {},
              leading: const Icon(Icons.settings),
              title: const Text("Settings"),
            ),
            const Divider(),
            ListTile(
              onTap: () {},
              leading: const Icon(Icons.info),
              title: const Text("About Us"),
            ),
            const Divider(),
            ListTile(
              onTap: () {},
              leading: const Icon(Icons.privacy_tip),
              title: const Text("Privacy Policy"),
            ),
            const Divider(),
            ListTile(
              onTap: () {},
              leading: const Icon(Icons.help),
              title: const Text("Help"),
            ),
          ],
        ),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "MY HOMEPAGE",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
                color: Colors.green.shade800,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
