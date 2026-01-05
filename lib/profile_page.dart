// import 'package:flutter/material.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';
// import 'package:project_practice/auth/login_page.dart';
// import 'package:project_practice/auth/register_page.dart';

// class ProfilePage extends StatefulWidget {
//   const ProfilePage({super.key});

//   @override
//   State<ProfilePage> createState() => _ProfilePageState();
// }

// class _ProfilePageState extends State<ProfilePage> {
//   final supabase = Supabase.instance.client;

//   String userName = '';
//   String userEmail = '';
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     fetchUserData();
//   }

//   Future<void> fetchUserData() async {
//     final user = supabase.auth.currentUser;
//     if (user == null) return;

//     setState(() => isLoading = true);

//     try {
//       final data = await supabase
//           .from('profile')
//           .select('name')
//           .eq('id', user.id)
//           .maybeSingle();

//       if (data != null) {
//         setState(() {
//           userName = data['name'] ?? 'User';
//           userEmail = user.email ?? '';
//         });
//       } else {
//         await supabase.from('profile').insert({'id': user.id, 'name': 'User'});
//         setState(() {
//           userName = 'User';
//           userEmail = user.email ?? '';
//         });
//       }
//     } catch (e) {
//       print("Error fetching profile: $e");
//       setState(() {
//         userName = 'User';
//         userEmail = supabase.auth.currentUser?.email ?? '';
//       });
//     } finally {
//       setState(() => isLoading = false);
//     }
//   }

//   Future<void> logout() async {
//     await supabase.auth.signOut();
//     Navigator.pushAndRemoveUntil(
//       context,
//       MaterialPageRoute(builder: (context) => const LoginPage()),
//       (route) => false,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("PROFILE"),
//         backgroundColor: Colors.green.shade600,
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : SingleChildScrollView(
//               padding: const EdgeInsets.all(25),
//               child: Column(
//                 children: [
//                   const SizedBox(height: 20),
//                   CircleAvatar(
//                     radius: 70,
//                     backgroundColor: Colors.green.shade600,
//                     child: const Icon(
//                       Icons.person,
//                       size: 70,
//                       color: Colors.white,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   Text(
//                     "Hi ${userName.isNotEmpty ? userName : 'User'}!",
//                     style: const TextStyle(
//                       fontSize: 42,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.green,
//                     ),
//                   ),
//                   const SizedBox(height: 30),
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.all(25),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(20),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.grey.shade300,
//                           blurRadius: 15,
//                           offset: const Offset(0, 8),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const Text(
//                           "Email",
//                           style: TextStyle(
//                             fontSize: 28,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         const SizedBox(height: 5),
//                         Text(
//                           userEmail.isNotEmpty ? userEmail : "No email added",
//                           style: const TextStyle(fontSize: 26),
//                         ),
//                         const SizedBox(height: 20),
//                         const Text(
//                           "Name",
//                           style: TextStyle(
//                             fontSize: 28,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         const SizedBox(height: 5),
//                         Text(
//                           userName.isNotEmpty ? userName : "User",
//                           style: const TextStyle(fontSize: 26),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 30),
//                   // Add Email button (always visible)
//                   ElevatedButton.icon(
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (_) => const RegisterPage()),
//                       );
//                     },
//                     icon: const Icon(Icons.email),
//                     label: const Text("Add / Change Email"),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.green.shade600,
//                       foregroundColor: Colors.white,
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 30,
//                         vertical: 15,
//                       ),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                   ElevatedButton.icon(
//                     onPressed: logout,
//                     icon: const Icon(Icons.logout),
//                     label: const Text("Logout"),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.red.shade400,
//                       foregroundColor: Colors.white,
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 30,
//                         vertical: 15,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:project_practice/auth/login_page.dart';
import 'package:project_practice/auth/register_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final supabase = Supabase.instance.client;

  String userName = '';
  String userEmail = '';
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchUserData();
  }

  Future<void> fetchUserData() async {
    final user = supabase.auth.currentUser;
    if (user == null) return;

    setState(() => isLoading = true);

    try {
      final data = await supabase
          .from('profile')
          .select('name')
          .eq('id', user.id)
          .maybeSingle();

      if (data != null) {
        setState(() {
          userName = data['name'] ?? 'User';
          userEmail = user.email ?? '';
        });
      } else {
        await supabase.from('profile').insert({'id': user.id, 'name': 'User'});
        setState(() {
          userName = 'User';
          userEmail = user.email ?? '';
        });
      }
    } catch (e) {
      print("Error fetching profile: $e");
      setState(() {
        userName = 'User';
        userEmail = supabase.auth.currentUser?.email ?? '';
      });
    } finally {
      setState(() => isLoading = false);
    }
  }

  Future<void> logout() async {
    await supabase.auth.signOut();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color themeGreen = Colors.green.shade600;

    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Stack(
              children: [
                // Top gradient background
                Container(
                  height: 220,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.green.shade600, Colors.green.shade400],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(40),
                    ),
                  ),
                ),
                SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: Column(
                    children: [
                      const SizedBox(height: 80),
                      // Modern green floating badge for profile icon
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          radius: 60,
                          backgroundColor: themeGreen,
                          child: Icon(
                            Icons.person,
                            size: 60,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Name greeting
                      Text(
                        "Hi, ${userName.isNotEmpty ? userName : 'User'} ",
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 35),

                      // ✅ Info card: reduced width, height, centered
                      Center(
                        child: Container(
                          width: 800,
                          height: 200,
                          padding: const EdgeInsets.all(25),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.shade400,
                                blurRadius: 25,
                                offset: const Offset(0, 12),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              infoItem(
                                "Name",
                                userName.isNotEmpty ? userName : "User",
                              ),
                              const SizedBox(height: 20),
                              infoItem(
                                "Email",
                                userEmail.isNotEmpty ? userEmail : "Not added",
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 40),

                      // ✅ Buttons with custom width and height
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 400,
                            height: 60,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const RegisterPage(),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.email_outlined),
                              label: const Text("Update Email"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: themeGreen,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                elevation: 8,
                                shadowColor: themeGreen,
                              ),
                            ),
                          ),
                          const SizedBox(width: 20),
                          SizedBox(
                            width: 400,
                            height: 60,
                            child: ElevatedButton.icon(
                              onPressed: logout,
                              icon: const Icon(Icons.logout_outlined),
                              label: const Text("Logout"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red.shade400,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                elevation: 8,
                                shadowColor: Colors.red,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 50),
                    ],
                  ),
                ),

                // ✅ Floating back arrow inside white circle
                Positioned(
                  top: 45,
                  left: 20,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.arrow_back,
                        size: 24,
                        color: Colors.green.shade600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  // Info item without underline
  Widget infoItem(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(fontSize: 18, color: Colors.grey.shade700),
        ),
      ],
    );
  }
}
