import 'package:flutter/material.dart';

class ProductDetailScreen extends StatelessWidget {
  final String name;
  final String price;
  final String image;

  ProductDetailScreen({
    required this.name,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Image.network(image, height: 200),
            SizedBox(height: 20),
            Text(name, style: TextStyle(fontSize: 22)),
            SizedBox(height: 10),
            Text(price, style: TextStyle(fontSize: 18)),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Added to Cart")),
                );
              },
              child: Text("Add to Cart"),
            )
          ],
        ),
      ),
    );
  }
}
