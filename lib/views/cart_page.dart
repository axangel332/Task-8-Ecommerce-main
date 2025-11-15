import 'package:flutter/material.dart';
import '../models/cart_model.dart';
import 'checkout_page.dart';

class CartPage extends StatefulWidget {
  final List<CartItem> cartItems;
  final Function onUpdate;

  CartPage({required this.cartItems, required this.onUpdate});

  @override
  _CartPageState createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  double get total {
    double sum = 0;
    for (var item in widget.cartItems) {
      sum += item.product.price * item.quantity;
    }
    return sum;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Cart"),
        backgroundColor: Colors.orange,
      ),
      body: widget.cartItems.isEmpty
          ? const Center(child: Text("Your cart is empty"))
          : ListView.builder(
              itemCount: widget.cartItems.length,
              itemBuilder: (context, index) {
                final item = widget.cartItems[index];

                return ListTile(
                  leading: Image.asset(item.product.image, width: 50),
                  title: Text(item.product.name),
                  subtitle: Text(
                    "₱${item.product.price} x ${item.quantity} = ₱${item.product.price * item.quantity}",
                  ),

                  // Quantity + Remove controls
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: () {
                          if (item.quantity > 1) {
                            setState(() => item.quantity--);
                          } else {
                            widget.cartItems.remove(item);
                          }
                          widget.onUpdate();
                        },
                      ),
                      Text("${item.quantity}"),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () {
                          setState(() => item.quantity++);
                          widget.onUpdate();
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
      bottomNavigationBar: widget.cartItems.isEmpty
          ? null
          : Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Total: ₱$total",
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                CheckoutPage(cartItems: widget.cartItems),
                          ),
                        );
                      },
                      child: const Text("Proceed to Checkout"),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
