import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../models/cart_model.dart';

class ProductDetailPage extends StatelessWidget {
  final ProductModel product;
  final Function(CartItem) onAddToCart;

  ProductDetailPage({required this.product, required this.onAddToCart});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
        backgroundColor: Colors.orange,
      ),
      body: Column(
        children: [
          Image.asset(product.image, height: 300, fit: BoxFit.cover),
          const SizedBox(height: 10),
          Text(product.name,
              style:
                  const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          Text(product.status, style: const TextStyle(color: Colors.grey)),
          Text("₱${product.price}",
              style:
                  const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(product.description, textAlign: TextAlign.center),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              onPressed: () {
                onAddToCart(CartItem(product: product));
                Navigator.pop(context);
              },
              child: const Text("Add to Cart"),
            ),
          )
        ],
      ),
    );
  }
}
