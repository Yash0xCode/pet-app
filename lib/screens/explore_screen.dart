import 'package:flutter/material.dart';
import '../models/product_model.dart';
import 'product_detail_screen.dart';

class ExploreScreen extends StatelessWidget {
  final void Function(Product product) onAddToCart;

  ExploreScreen({
    required this.onAddToCart,
  });

  final List<String> filters = [
    "All",
    "Dog",
    "Cat",
    "Small Animal",
    "Bird",
  ];

  final List<Map<String, String>> categories = [
    {
      "name": "Dog Food",
      "image": "https://images.unsplash.com/photo-1494253109108-2e30c049369b",
      "color": "E8F5F4",
      "price": "Rs 299",
      "desc": "Tasty meal for active dogs.",
      "weight": "350g"
    },
    {
      "name": "Dog Treats",
      "image": "https://images.unsplash.com/photo-1450778869180-41d0601e046e",
      "color": "FFF1E6",
      "price": "Rs 199",
      "desc": "Crunchy treats for good pups.",
      "weight": "250g"
    },
    {
      "name": "Dog Treatment",
      "image": "https://images.unsplash.com/photo-1558944351-83c3d1e9076a",
      "color": "EAF4FF",
      "price": "Rs 499",
      "desc": "Basic care kit for home use.",
      "weight": "1 kit"
    },
    {
      "name": "Dog Grooming",
      "image": "https://images.unsplash.com/photo-1507146426996-ef05306b995a",
      "color": "F3E9FF",
      "price": "Rs 799",
      "desc": "Gentle grooming essentials.",
      "weight": "500g"
    },
    {
      "name": "Dog Bed",
      "image": "https://images.unsplash.com/photo-1519681393784-d120267933ba",
      "color": "E9F5FF",
      "price": "Rs 999",
      "desc": "Soft bed for cozy naps.",
      "weight": "1 pc"
    },
    {
      "name": "Dog Toy",
      "image": "https://images.unsplash.com/photo-1548199973-03cce0bbc87b",
      "color": "FFF7E8",
      "price": "Rs 149",
      "desc": "Fun toy for playful time.",
      "weight": "1 pc"
    },
  ];
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final imageSize = width * 0.2;

    return Scaffold(
      appBar: AppBar(title: Text("Explore Categories"), centerTitle: true),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(12),
            child: Container(
              height: 45,
              padding: EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  )
                ],
              ),
              child: Row(
                children: [
                  Icon(Icons.search, color: Colors.grey),
                  SizedBox(width: 8),
                  Text(
                    "Search product or brand",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: filters.length,
              itemBuilder: (context, index) {
                final label = filters[index];
                final isActive = index == 0;
                return Container(
                  margin: EdgeInsets.only(left: 12),
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isActive ? Color(0xFFE2F1F1) : Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: Color(0xFF146C6A)),
                  ),
                  child: Text(
                    label,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isActive ? Color(0xFF146C6A) : Colors.black,
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 10),
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(12),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final item = categories[index];
                final colorHex = item["color"]!;
                final bgColor = Color(int.parse("0xFF$colorHex"));
                return GestureDetector(
                  onTap: () {
                    final product = Product(
                      name: item["name"]!,
                      image: item["image"]!,
                      price: item["price"]!,
                      description: item["desc"]!,
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductDetailScreen(
                          product: product,
                          weight: item["weight"]!,
                          onAddToCart: onAddToCart,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            item["image"]!,
                            height: imageSize,
                            width: imageSize,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          item["name"]!,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
