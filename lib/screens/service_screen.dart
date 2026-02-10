import 'package:flutter/material.dart';

class ServiceScreen extends StatelessWidget {
  final List<String> services = [
    "Grooming",
    "Pet Sitting",
    "Training",
    "Health Check"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Services")),
      body: ListView.builder(
        itemCount: services.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(Icons.pets),
            title: Text(services[index]),
          );
        },
      ),
    );
  }
}
