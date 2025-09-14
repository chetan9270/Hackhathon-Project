import 'package:flutter/material.dart';

class ItineraryPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Your Itinerary"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_none),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Day 1: Exploring Kyoto's Rich Heritage",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
            Text(
              "Monday, October 26",
              style: TextStyle(color: Colors.grey[600]),
            ),
            SizedBox(height: 16),
            _buildCard(
              image: "https://upload.wikimedia.org/wikipedia/commons/3/3f/Kinkaku-ji_the_Golden_Pavilion_in_Kyoto_overlooking_the_pond_-_panoramio.jpg",
              title: "Kinkaku-ji Temple",
              duration: "2-3 hours",
              category: "Culture",
              description:
              "Visit the iconic Golden Pavilion, a Zen Buddhist temple. Explore its beautiful gardens and admire the shimmering reflection on the pond.",
            ),
            SizedBox(height: 16),
            _buildCard(
              image: "https://upload.wikimedia.org/wikipedia/commons/6/62/Arashiyama_Bamboo_Grove_%2838968275981%29.jpg",
              title: "Arashiyama Bamboo Grove",
              duration: "1-2 hours",
              category: "Nature",
              description:
              "Stroll through the mesmerizing bamboo forest. Consider a rickshaw ride for a unique experience.",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard({
    required String image,
    required String title,
    required String duration,
    required String category,
    required String description,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(image, height: 180, width: double.infinity, fit: BoxFit.cover),
          Padding(
            padding: EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                    SizedBox(width: 4),
                    Text(duration, style: TextStyle(color: Colors.grey[700])),
                    SizedBox(width: 12),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(category, style: TextStyle(fontSize: 12)),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text(
                  description,
                  style: TextStyle(color: Colors.grey[700], fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
