// 3. Design an e-commerce style product detail screen using Stack for the image with an overlay discount badge, Wrap for tag chips, and Expanded/Flexible for the price and Add-to-Cart button row.
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: EcommerceDetail()));

class EcommerceDetail extends StatelessWidget {
  const EcommerceDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product Details')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(height: 300, width: double.infinity, color: Colors.grey[300], child: const Icon(Icons.image, size: 100)),
              Positioned(
                top: 20,
                right: 20,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  color: Colors.red,
                  child: const Text('20% OFF', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Premium Running Shoes', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                const Wrap(
                  spacing: 8.0,
                  children: [
                    Chip(label: Text('Sports')),
                    Chip(label: Text('Running')),
                    Chip(label: Text('Comfort')),
                  ],
                ),
                const SizedBox(height: 20),
                const Text('Product description goes here. High quality material and durable design.'),
              ],
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                const Expanded(child: Text('\$120.00', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green))),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15)),
                  child: const Text('Add to Cart'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
