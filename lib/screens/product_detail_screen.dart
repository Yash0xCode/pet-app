import 'package:flutter/material.dart';
import '../models/product_model.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;
  final String weight;
  final void Function(Product product)? onAddToCart;

  ProductDetailScreen({
    required this.product,
    this.weight = "350g",
    this.onAddToCart,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int qty = 1;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final imageSize = width * 0.55;

    return Scaffold(
      appBar: AppBar(
        title: Text(""),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.favorite_border),
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.network(
                          widget.product.image,
                          height: imageSize,
                          width: imageSize,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            widget.product.name,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Text(
                          widget.product.price,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Text(widget.weight, style: TextStyle(color: Colors.grey)),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.star, size: 18, color: Colors.orange),
                        Icon(Icons.star, size: 18, color: Colors.orange),
                        Icon(Icons.star, size: 18, color: Colors.orange),
                        Icon(Icons.star, size: 18, color: Colors.orange),
                        Icon(Icons.star_border, size: 18, color: Colors.orange),
                        SizedBox(width: 6),
                        Text("4.0"),
                      ],
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            children: [
                              IconButton(
                                onPressed: () {
                                  if (qty > 1) {
                                    setState(() => qty--);
                                  }
                                },
                                icon: Icon(Icons.remove),
                              ),
                              Text(qty.toString()),
                              IconButton(
                                onPressed: () {
                                  setState(() => qty++);
                                },
                                icon: Icon(Icons.add),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Row(
                      children: [
                        Text(
                          "Repeat Order",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Spacer(),
                        Text(
                          "Calculate",
                          style: TextStyle(color: Color(0xFF146C6A)),
                        ),
                        SizedBox(width: 8),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Text("No thanks"),
                              Icon(Icons.keyboard_arrow_down, size: 16),
                            ],
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: 16),
                    ExpansionTile(
                      title: Text("Product Detail"),
                      children: [
                        Padding(
                          padding: EdgeInsets.all(12),
                          child: Text(widget.product.description),
                        )
                      ],
                    ),
                    ExpansionTile(
                      title: Text("Composition"),
                      children: [
                        Padding(
                          padding: EdgeInsets.all(12),
                          child: Text("Chicken, rice, vitamins, and minerals."),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () {
                  widget.onAddToCart?.call(widget.product);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Added to Cart")),
                  );
                },
                child: Text(
                  "ADD TO CART",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
