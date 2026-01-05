import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:project_practice/auth/login_page.dart';
import 'package:project_practice/widgets/inputfield_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _cPasswordController = TextEditingController();
  bool _isLoading = false;
  final _supabase = Supabase.instance.client;

  Future<void> register() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      // Sign up user (email confirmation will be sent)
      final response = await _supabase.auth.signUp(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );
      final user = response.user;
      if (user == null) throw Exception("User creation failed");

      // Insert user profile
      await _supabase.from('profile').insert({
        'id': user.id,
        'name': _nameController.text.trim(),
      });

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Registration successful! 🎉\nCheck your email to verify your account.",
          ),
          duration: Duration(seconds: 4),
        ),
      );

      // Clear form
      _nameController.clear();
      _emailController.clear();
      _passwordController.clear();
      _cPasswordController.clear();
      _formKey.currentState?.reset();
      setState(() {});

      // Wait before navigating to LoginPage
      await Future.delayed(const Duration(seconds: 4));
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );
    } on AuthApiException catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.message)));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Stack(
          children: [
            // Background image
            Image.asset(
              "assets/images/g8.jpg", // Replace with your image
              height: 1000,
              width: 1200,
              fit: BoxFit.contain,
            ),

            // Registration card
            Positioned(
              right: 90,
              top: MediaQuery.of(context).size.height / 2 - 235,
              child: SizedBox(
                height: 490,
                width: 360,
                child: Card(
                  color: const Color.fromARGB(255, 138, 154, 91),
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Form(
                      key: _formKey,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Register Form",
                            style: TextStyle(fontSize: 20),
                          ),
                          const SizedBox(height: 20),

                          // Name
                          InputField(
                            controller: _nameController,
                            keyboardType: TextInputType.text,
                            labelText: "Name",
                            hintText: "Enter Name",
                            prefixIcon: Icons.person,
                            validator: (v) =>
                                v == null || v.isEmpty ? "Enter name" : null,
                          ),
                          const SizedBox(height: 10),

                          // Email
                          InputField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            labelText: "Email",
                            hintText: "Enter Email",
                            prefixIcon: Icons.email,
                            validator: (v) {
                              if (v == null || v.isEmpty) return "Enter email";
                              if (!RegExp(
                                r'^((cse|eee|ce)_\d{16}@lus\.ac\.bd|[a-zA-Z0-9._%+-]+@gmail\.com)$',
                              ).hasMatch(v)) {
                                return "Use your institutional email or gmail";
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 10),

                          // Password
                          InputField(
                            controller: _passwordController,
                            keyboardType: TextInputType.visiblePassword,
                            labelText: "Password",
                            hintText: "Enter Password",
                            prefixIcon: Icons.lock,
                            validator: (v) {
                              if (v == null || v.length < 8)
                                return "Minimum 8 characters";
                              return null;
                            },
                          ),
                          const SizedBox(height: 10),

                          // Confirm Password
                          InputField(
                            controller: _cPasswordController,
                            keyboardType: TextInputType.visiblePassword,
                            labelText: "Confirm Password",
                            hintText: "Confirm Password",
                            prefixIcon: Icons.lock,
                            validator: (v) {
                              if (v != _passwordController.text)
                                return "Passwords do not match";
                              return null;
                            },
                          ),
                          const SizedBox(height: 20),

                          // Register button
                          ElevatedButton(
                            onPressed: _isLoading ? null : register,
                            child: _isLoading
                                ? const CircularProgressIndicator(
                                    color: Colors.white,
                                  )
                                : const Text("Register"),
                          ),
                          const SizedBox(height: 20),

                          // Go to Login page
                          GestureDetector(
                            onTap: () => Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginPage(),
                              ),
                            ),
                            child: const Text(
                              "Already have an account? Login",
                              style: TextStyle(decoration: TextDecoration.none),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
