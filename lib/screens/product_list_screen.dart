import 'package:flutter/material.dart';
import 'product_detail_screen.dart';

class ProductListScreen extends StatelessWidget {
  final List<Map<String, String>> products = [
    {
      "name": "Dog Food",
      "price": "₹499",
      "image": "https://images.unsplash.com/photo-1583337130417-3346a1be7dee"
    },
    {
      "name": "Cat Food",
      "price": "₹399",
      "image": "https://images.unsplash.com/photo-1592194996308-7b43878e84a6"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Products")),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          var product = products[index];
          return Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              leading: Image.network(product["image"]!, width: 50),
              title: Text(product["name"]!),
              subtitle: Text(product["price"]!),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetailScreen(
                      name: product["name"]!,
                      price: product["price"]!,
                      image: product["image"]!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
