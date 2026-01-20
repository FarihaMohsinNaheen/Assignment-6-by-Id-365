import 'package:flutter/material.dart';
import 'package:project_practice/aboutus_page.dart';
import 'package:project_practice/profile_page.dart';
import 'package:project_practice/settings_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:project_practice/auth/login_page.dart';
import 'cart_page.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final supabase = Supabase.instance.client;

  // Cart items using lists
  List<String> cartItemNames = [];
  List<double> cartItemPrices = [];

  //size of image
  final double itemImageHeight = 250;
  final double itemImageWidth = 300;

  // User info
  String userName = '';
  String userEmail = '';

  @override
  void initState() {
    super.initState();
    fetchUserProfile();
  }

  Future<void> fetchUserProfile() async {
    final user = supabase.auth.currentUser;
    if (user == null) return;

    try {
      final data = await supabase
          .from('profile')
          .select('name')
          .eq('id', user.id)
          .maybeSingle();

      setState(() {
        userName = data != null ? data['name'] ?? 'User' : 'User';
        userEmail = user.email ?? '';
      });
    } catch (e) {
      print("Error fetching profile: $e");
      setState(() {
        userName = 'User';
        userEmail = supabase.auth.currentUser?.email ?? '';
      });
    }
  }

  void addToCart(String name, String price) {
    setState(() {
      cartItemNames.add(name);
      cartItemPrices.add(double.parse(price));
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Item added to cart"),
        duration: Duration(seconds: 1),
      ),
    );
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
    return Scaffold(
      appBar: AppBar(
        title: const Text("HOMEPAGE"),
        backgroundColor: Colors.green.shade400,
        foregroundColor: Colors.white,
        leading: const Icon(Icons.home),
      ),

      // Drawer
      endDrawer: Drawer(
        child: ListView(
          children: [
            const SizedBox(height: 20),
            Center(
              child: CircleAvatar(
                radius: 35,
                backgroundColor: Colors.green.shade400,
                child: const Icon(Icons.person, size: 40, color: Colors.white),
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: Text(
                userName.isNotEmpty ? userName : "User",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Center(
              child: Text(
                userEmail.isNotEmpty ? userEmail : "No email added",
                style: const TextStyle(fontSize: 14, color: Colors.black54),
              ),
            ),
            const SizedBox(height: 20),
            const Divider(),
            ListTile(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const Homepage()),
                );
              },
              leading: const Icon(Icons.home),
              title: const Text("Homepage"),
            ),
            const Divider(),
            ListTile(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProfilePage()),
                );
              },
              leading: const Icon(Icons.person),
              title: const Text("Profile"),
            ),
            const Divider(),
            ListTile(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SettingsPage()),
                );
              },
              leading: const Icon(Icons.settings),
              title: const Text("Settings"),
            ),
            const Divider(),
            ListTile(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AboutusPage()),
                );
              },
              leading: const Icon(Icons.info),
              title: const Text("About Us"),
            ),
            const Divider(),
            ListTile(
              onTap: logout,
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Logout", style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
      ),

      //all Grocery items
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.count(
          crossAxisCount: 4,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: [
            groceryItem("Meat", "600.00", "assets/images/meat.jpg"),
            groceryItem("Chicken", "350.00", "assets/images/Chicken.jpg"),
            groceryItem("Hilsha Fish", "2000.00", "assets/images/Fish.jpg"),
            groceryItem("Bread", "50.00", "assets/images/bread.png"),
            groceryItem("Eggs", "60.00", "assets/images/egg.jpg"),
            groceryItem("Rice", "4000.00", "assets/images/rice.jpg"),
            groceryItem("Potato", "70.00", "assets/images/potato.jpg"),
            groceryItem("Onion", "65.00", "assets/images/onion.jpg"),
            groceryItem("Tomato", "50.00", "assets/images/tomato.jpg"),
            groceryItem("Oil", "100.00", "assets/images/oil.png"),
            groceryItem("Milk", "120.00", "assets/images/milk.jpg"),
            groceryItem("Ginger", "250.00", "assets/images/ginger.jpg"),
            groceryItem("Butter", "180.00", "assets/images/butter.jpg"),
            groceryItem("Juice", "35.00", "assets/images/juice.jpg"),
            groceryItem("Garlic", "250.00", "assets/images/garlic.jpg"),
            groceryItem(
              "Chocolate Syrup",
              "550.00",
              "assets/images/chocolate.jpg",
            ),
            groceryItem("Coffee", "800.00", "assets/images/coffee.jpg"),
            groceryItem("Tea", "140.00", "assets/images/tea.jpg"),
            groceryItem("Sugar", "135.00", "assets/images/sugar.jpg"),
            groceryItem("Salt", "120.00", "assets/images/salt.jpg"),
          ],
        ),
      ),

      // Floating cart button
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green.shade400,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CartPage(
                itemNames: cartItemNames,
                itemPrices: cartItemPrices,
              ),
            ),
          );
        },
        child: Text(
          "🛒 ${cartItemNames.length}",
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
    );
  }

  Widget groceryItem(String name, String price, String image) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 5)],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: itemImageHeight,
              width: itemImageWidth,
              child: Image.asset(image, fit: BoxFit.contain),
            ),
            const SizedBox(height: 6),
            Text(
              name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "\Tk.$price",
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                GestureDetector(
                  onTap: () => addToCart(name, price),
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.green.shade400,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.add, color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
