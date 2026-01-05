import 'package:flutter/material.dart';
import 'package:project_practice/auth/register_page.dart';
import 'package:project_practice/home_page.dart';
import 'package:project_practice/widgets/inputfield_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController =
      TextEditingController(); // Controller for email input
  final TextEditingController _passwordController =
      TextEditingController(); // Controller for password input

  bool _isLoading = false; //  loading indicator
  final _supabase = Supabase.instance.client;

  // Login function
  void login() async {
    String email = _emailController.text.trim();
    String password = _passwordController.text.trim();

    setState(() {
      _isLoading = true; // Start loading
    });

    try {
      // Supabase login request
      final response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user != null) {
        // Navigate to welcome page on success
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => Homepage()),
        );
      }

      // Clear input fields after login
      _emailController.clear();
      _passwordController.clear();
    } on AuthApiException catch (e) {
      //Error message if login fails
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false; // Stop loading
        });
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Stack(
          children: [
            //image
            Image.asset(
              "assets/images/g8.jpg",
              height: 1200,
              width: 1200,
              fit: BoxFit.contain,
            ),

            // Login card
            Positioned(
              right: 100,
              top: MediaQuery.of(context).size.height / 2 - 200,
              child: SizedBox(
                height: 400,
                width: 350,
                child: Card(
                  color: Color.fromARGB(255, 138, 154, 91),
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Form(
                      key: _formKey,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Login Form",
                            style: TextStyle(fontSize: 20),
                          ),
                          const SizedBox(height: 30),

                          // Email input field
                          InputField(
                            controller: _emailController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Field is empty!!";
                              }
                              return null;
                            },
                            labelText: "Email",
                            hintText: "Enter email",
                            prefixIcon: Icons.email,
                            keyboardType: TextInputType.emailAddress,
                          ),

                          const SizedBox(height: 10),

                          // Password input field
                          InputField(
                            controller: _passwordController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Field is empty!!";
                              }
                              return null;
                            },
                            labelText: "Password",
                            hintText: "Enter password",
                            prefixIcon: Icons.lock,
                            keyboardType: TextInputType.visiblePassword,
                          ),

                          const SizedBox(height: 10),

                          // Login button
                          ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                login();
                              }
                            },
                            child: _isLoading
                                ? const CircularProgressIndicator()
                                : const Text("Login"),
                          ),

                          const SizedBox(height: 20),

                          // Goes to register page
                          GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => RegisterPage(),
                              ),
                            ),
                            child: const Text(
                              "Don't have an account? Register",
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
