import 'package:flutter/material.dart';

class ExploreScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Explore Categories")),
      body: GridView.count(
        crossAxisCount: 2,
        padding: EdgeInsets.all(10),
        children: [
          categoryBox("Dog"),
          categoryBox("Cat"),
          categoryBox("Bird"),
          categoryBox("Accessories"),
        ],
      ),
    );
  }

  Widget categoryBox(String title) {
    return Card(
      child: Center(
        child: Text(
          title,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
