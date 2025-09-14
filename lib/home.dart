import 'package:flutter/material.dart';
import 'trip.dart'; // ✅ ItineraryFormPage
import 'dashboard.dart'; // ✅ Dashboard page
import 'MapAr.dart'; // ✅ ExplorePage
import 'SafetyHub.dart'; // ✅ SafetyHubPage
import 'Profile.dart'; // ✅ ProfilePage
import 'DigitalId.dart';
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.blueAccent,
        title: const Text(
          "Hello!Ready for your smart trip?",
          style: TextStyle(color: Colors.black, fontSize: 20,fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // AI Itinerary Planner Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: const DecorationImage(
                  image: AssetImage("images/city.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Start Planning Your Trip",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Craft your perfect adventure with our intelligent AI planner.",
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      shape: const StadiumBorder(),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ItineraryFormPage(),
                        ),
                      );
                    },
                    child: const Text("AI Itinerary Planner"),
                  )
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Feature Cards Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.1,

              children: [
                _buildFeatureCard(
                  context,
                  Icons.dashboard,
                  "Dashboard",
                  "View your daily schedule and safety report.",
                ),
                _buildFeatureCard(
                  context,
                  Icons.map,
                  "Map & AR Navigation",
                  "Explore your surroundings with augmented reality.",
                ),
                _buildFeatureCard(
                  context,
                  Icons.shield,
                  "Safety Hub",
                  "Access emergency services and local alerts.",
                ),
                _buildFeatureCard(
                  context,
                  Icons.verified_user,
                  "Blockchain Digital ID",
                  "Secure & verifiable identity for seamless travel.",
                ),
              ],
            ),
          ],
        ),
      ),

      // Floating action button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Add action
        },
        backgroundColor: Colors.purple,
        child: const Icon(Icons.add),
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.black,
        backgroundColor: Colors.cyan,
        unselectedItemColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ItineraryFormPage()),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ExplorePage()),
            );
          } else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfilePage()),
            );
          }
          // index 0 = Home
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today), label: "Itinerary"),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: "Map"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  // Reusable Feature Card Widget with Navigation
  Widget _buildFeatureCard(
      BuildContext context, IconData icon, String title, String subtitle) {
    return GestureDetector(
      onTap: () {
        if (title == "Dashboard") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const DashboardPage()),
          );
        } else if (title == "Map & AR Navigation") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ExplorePage()),
          );
        } else if (title == "Safety Hub") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SafetyHubPage()),
          );
        } else if (title == "Blockchain Digital ID") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const DigitalIDPage()), // ✅ Correct
          );
        }

      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 30, color: Colors.purple),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: const TextStyle(color: Colors.black54, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
