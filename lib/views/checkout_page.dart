import 'package:e_commerce/models/cart_model.dart';
import 'package:flutter/material.dart';

class CheckoutPage extends StatefulWidget {
  final List<CartItem> cartItems;

  const CheckoutPage({super.key, required this.cartItems});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  String selectedPayment = "Cash on Delivery";

  double get subtotal {
    return widget.cartItems.fold(
      0,
      (sum, item) => sum + (item.product.price * item.quantity),
    );
  }

  double shippingFee = 120; // Fixed shipping fee

  @override
  Widget build(BuildContext context) {
    double total = subtotal + shippingFee;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: const Text("Checkout"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // DELIVERY INFO
            _sectionTitle("Delivery Information"),
            _deliveryInfoCard(),

            const SizedBox(height: 20),

            // ORDER SUMMARY
            _sectionTitle("Order Summary"),
            _orderSummary(),

            const SizedBox(height: 20),

            // PAYMENT METHOD
            _sectionTitle("Payment Method"),
            _paymentMethods(),

            const SizedBox(height: 20),

            // PRICE DETAILS
            _sectionTitle("Price Summary"),
            _priceSummary(subtotal, shippingFee, total),

            const SizedBox(height: 20),

            // PLACE ORDER
            _placeOrderButton(total),
          ],
        ),
      ),
    );
  }

  // ---------------------------- Widgets ----------------------------

  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  // DELIVERY CARD
  Widget _deliveryInfoCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Name: Juan Dela Cruz",
              style: TextStyle(fontWeight: FontWeight.w600)),
          SizedBox(height: 4),
          Text("Phone: 09123456789"),
          SizedBox(height: 4),
          Text("Address: Brgy. Poblacion, Makati City"),
        ],
      ),
    );
  }

  // ORDER SUMMARY
  Widget _orderSummary() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Column(
        children: widget.cartItems.map((item) {
          return ListTile(
            leading: Image.asset(item.product.image, width: 55),
            title: Text(item.product.name),
            subtitle: Text("Qty: ${item.quantity}"),
            trailing: Text("₱${item.product.price * item.quantity}"),
          );
        }).toList(),
      ),
    );
  }

  // PAYMENT METHODS
  Widget _paymentMethods() {
    return Column(
      children: [
        RadioListTile(
          value: "Cash on Delivery",
          groupValue: selectedPayment,
          title: const Text("Cash on Delivery (COD)"),
          onChanged: (val) => setState(() => selectedPayment = val!),
        ),
        RadioListTile(
          value: "GCash",
          groupValue: selectedPayment,
          title: const Text("GCash"),
          onChanged: (val) => setState(() => selectedPayment = val!),
        ),
        RadioListTile(
          value: "Credit/Debit Card",
          groupValue: selectedPayment,
          title: const Text("Credit/Debit Card"),
          onChanged: (val) => setState(() => selectedPayment = val!),
        ),
      ],
    );
  }

  // PRICE SUMMARY
  Widget _priceSummary(double subtotal, double shipping, double total) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Column(
        children: [
          _priceRow("Subtotal", subtotal),
          _priceRow("Shipping Fee", shipping),
          const Divider(),
          _priceRow("Total", total, bold: true),
        ],
      ),
    );
  }

  Widget _priceRow(String label, double amount, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(
                  fontWeight: bold ? FontWeight.bold : FontWeight.w500)),
          Text("₱${amount.toStringAsFixed(2)}",
              style: TextStyle(
                  fontWeight: bold ? FontWeight.bold : FontWeight.w600)),
        ],
      ),
    );
  }

  // PLACE ORDER BUTTON
  Widget _placeOrderButton(double total) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.orange,
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text("Order Successful"),
              content: Text(
                "Your order has been placed!\n\nTotal Paid: ₱${total.toStringAsFixed(2)}",
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.pop(context); // Back to cart
                    Navigator.pop(context); // Back to home
                  },
                  child: const Text("OK"),
                )
              ],
            ),
          );
        },
        child: const Text(
          "Place Order",
          style: TextStyle(fontSize: 16, color: Colors.white),
        ),
      ),
    );
  }
}
