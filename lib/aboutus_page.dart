import 'package:flutter/material.dart';

class AboutusPage extends StatelessWidget {
  const AboutusPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ABOUT US"),
        backgroundColor: Colors.green.shade400,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20), // normal padding
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // App Name
              Padding(
                padding: const EdgeInsets.only(bottom: 20), // simple spacing
                child: const Text(
                  "Green Basket",
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              Text(
                "Welcome to Green Basket, your new favorite way to shop for groceries! "
                "Find fresh fruits, vegetables, snacks, and everyday essentials—all delivered straight to your doorstep. "
                "Say goodbye to long lines and heavy bags, and hello to convenience at your fingertips.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, color: Colors.black87),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 30),
                child: Image.asset(
                  "assets/images/g14.png",
                  height: 400,
                  width: 450,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
