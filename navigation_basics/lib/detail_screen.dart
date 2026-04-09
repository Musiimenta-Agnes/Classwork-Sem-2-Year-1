import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final String productName;
  final double price;

  const DetailScreen({
    super.key,
    required this.productName,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(productName)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Product: $productName', style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 10),
            Text('Price: UGX ${price.toStringAsFixed(0)}', style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}