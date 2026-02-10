import 'package:flutter/material.dart';

class ServiceScreen extends StatelessWidget {
  final List<Map<String, String>> categories = [
    {"name": "Cat Grooming", "icon": "cat"},
    {"name": "Dog Grooming", "icon": "dog"},
    {"name": "Fish Grooming", "icon": "fish"},
    {"name": "Bird Grooming", "icon": "bird"},
    {"name": "Nail Grooming", "icon": "nail"},
  ];

  final List<Map<String, String>> services = [
    {
      "title": "Bathing & Drying",
      "image": "https://images.unsplash.com/photo-1517849845537-4d257902454a"
    },
    {
      "title": "Dog Sitting",
      "image": "https://images.unsplash.com/photo-1507146426996-ef05306b995a"
    },
    {
      "title": "Hair Styling",
      "image": "https://images.unsplash.com/photo-1517849845537-4d257902454a"
    },
    {
      "title": "Teeth Cleaning",
      "image": "https://images.unsplash.com/photo-1558944351-83c3d1e9076a"
    },
    {
      "title": "Nail Trimming",
      "image": "https://images.unsplash.com/photo-1517849845537-4d257902454a"
    },
    {
      "title": "Flea Treatment",
      "image": "https://images.unsplash.com/photo-1558944351-83c3d1e9076a"
    },
    {
      "title": "Dental Hygiene",
      "image": "https://images.unsplash.com/photo-1558944351-83c3d1e9076a"
    },
    {
      "title": "Pet Care",
      "image": "https://images.unsplash.com/photo-1517849845537-4d257902454a"
    },
    {
      "title": "Flea Control",
      "image": "https://images.unsplash.com/photo-1558944351-83c3d1e9076a"
    },
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final gridCount = width > 800 ? 4 : 3;

    return Scaffold(
      appBar: AppBar(title: Text("Services")),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.all(12),
            height: 140,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              image: DecorationImage(
                image: NetworkImage(
                  "https://images.unsplash.com/photo-1507146426996-ef05306b995a",
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(
            height: 70,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final item = categories[index];
                return Container(
                  margin: EdgeInsets.only(left: 12),
                  width: 80,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: Offset(0, 3),
                      )
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.pets, color: Color(0xFF146C6A)),
                      SizedBox(height: 4),
                      Text(
                        item["name"]!,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                    ],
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
                crossAxisCount: gridCount,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: services.length,
              itemBuilder: (context, index) {
                final item = services[index];
                return ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Stack(
                    children: [
                      Image.network(
                        item["image"]!,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.black54,
                                Colors.transparent,
                              ],
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                            ),
                          ),
                          child: Text(
                            item["title"]!,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      )
                    ],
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
