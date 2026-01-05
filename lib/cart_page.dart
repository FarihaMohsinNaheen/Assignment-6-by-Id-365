import 'package:flutter/material.dart';
import 'package:project_practice/orderconfirm_page.dart';

// Model for each cart item
class CartItem {
  String name;
  double price; // current total price for quantity
  double unitPrice; // original price per item
  int quantity;

  CartItem({required this.name, required this.unitPrice, this.quantity = 1})
    : price = unitPrice * quantity;
}

class CartPage extends StatefulWidget {
  final List<String> itemNames;
  final List<double> itemPrices;

  const CartPage({
    super.key,
    required this.itemNames,
    required this.itemPrices,
  });

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final _formKey = GlobalKey<FormState>();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();

  late List<CartItem> cartItems;

  @override
  void initState() {
    super.initState();
    cartItems = List.generate(
      widget.itemNames.length,
      (index) => CartItem(
        name: widget.itemNames[index],
        unitPrice: widget.itemPrices[index],
      ),
    );
  }

  double get totalPrice {
    return cartItems.fold(0, (sum, item) => sum + item.price);
  }

  void removeItem(int index) {
    setState(() {
      cartItems.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Item removed from cart"),
        duration: Duration(seconds: 1),
      ),
    );
  }

  void incrementQuantity(int index) {
    setState(() {
      cartItems[index].quantity += 1;
      cartItems[index].price =
          cartItems[index].unitPrice * cartItems[index].quantity;
    });
  }

  void decrementQuantity(int index) {
    setState(() {
      if (cartItems[index].quantity > 1) {
        cartItems[index].quantity -= 1;
        cartItems[index].price =
            cartItems[index].unitPrice * cartItems[index].quantity;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Cart"),
        backgroundColor: Colors.green.shade400,
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          if (cartItems.isEmpty)
            const Padding(
              padding: EdgeInsets.all(20),
              child: Center(
                child: Text(
                  "Your cart is empty",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            )
          else
            ...cartItems.asMap().entries.map((entry) {
              int index = entry.key;
              CartItem item = entry.value;

              return Card(
                margin: const EdgeInsets.symmetric(vertical: 5),
                child: ListTile(
                  title: Text(item.name),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // - button
                      IconButton(
                        icon: const Icon(Icons.remove, color: Colors.orange),
                        onPressed: () => decrementQuantity(index),
                      ),

                      // Quantity display
                      Text(" ${item.quantity} "),

                      // + button
                      IconButton(
                        icon: const Icon(Icons.add, color: Colors.green),
                        onPressed: () => incrementQuantity(index),
                      ),

                      const SizedBox(width: 10),

                      // Show current price
                      Text("Tk.${item.price}"),

                      // Delete button
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => removeItem(index),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),

          const Divider(height: 30, thickness: 2),

          // Total price
          Text(
            "Total: Tk.$totalPrice",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 20),

          // Form for phone and address
          Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: "Phone Number",
                    border: OutlineInputBorder(),
                    hintText: "Enter 11-digit number",
                  ),
                  maxLength: 11,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Phone number is required";
                    }
                    if (!RegExp(r'^\d{11}$').hasMatch(value)) {
                      return "Phone number must be exactly 11 digits";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: addressController,
                  decoration: const InputDecoration(
                    labelText: "Address",
                    border: OutlineInputBorder(),
                    hintText: "Enter your address",
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Address is required";
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
          Row(
            children: const [
              Text(
                "Payment Method: ",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Text("Cash on Delivery", style: TextStyle(fontSize: 16)),
            ],
          ),
          const SizedBox(height: 20),

          // Place Order Button
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green.shade400,
              minimumSize: const Size.fromHeight(50),
            ),
            onPressed: () {
              if (cartItems.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Your cart is empty!"),
                    duration: Duration(seconds: 1),
                  ),
                );
                return;
              }
              if (_formKey.currentState!.validate()) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const OrderconfirmPage()),
                );
              }
            },
            child: const Text("Place Order", style: TextStyle(fontSize: 18)),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
