import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // ✅ User data (these will come from backend later)
  String name = "Amelia Clarke";
  String email = "amelia.clarke@example.com";
  String nationality = "Canadian";
  String profileImage =
      "https://i.pravatar.cc/150?img=47"; // sample profile image

  // ✅ Trip details
  String destination = "Kyoto, Japan";
  String duration = "7 Days";
  String budget = "\$2,500";

  // ✅ Preferences
  bool notifications = false;
  bool locationSharing = false;
  bool safetyAlerts = true;

  // ✅ Emergency contacts (list so backend can update)
  List<Map<String, String>> contacts = [
    {"name": "Alice Smith", "phone": "+1 (323) 123-4567"},
    {"name": "Bob Johnson", "phone": "+1 (530) 987-6543"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Profile Info
            CircleAvatar(
              radius: 45,
              backgroundImage: NetworkImage(profileImage),
            ),
            const SizedBox(height: 12),
            Text(name,
                style:
                const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(email, style: const TextStyle(color: Colors.grey)),
            Text(nationality, style: const TextStyle(color: Colors.grey)),

            const SizedBox(height: 20),

            // Trip Details Card
            _buildCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("My Trip Details",
                      style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  _tripDetailRow(Icons.location_on, "Upcoming Destination",
                      destination),
                  _tripDetailRow(Icons.calendar_today, "Duration", duration),
                  _tripDetailRow(Icons.attach_money, "Budget", budget),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Preferences
            _buildCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Preferences",
                      style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  SwitchListTile(
                    title: const Text("Notifications"),
                    value: notifications,
                    onChanged: (val) {
                      setState(() => notifications = val);
                    },
                  ),
                  SwitchListTile(
                    title: const Text("Location Sharing"),
                    value: locationSharing,
                    onChanged: (val) {
                      setState(() => locationSharing = val);
                    },
                  ),
                  SwitchListTile(
                    title: const Text("Safety Alerts"),
                    value: safetyAlerts,
                    onChanged: (val) {
                      setState(() => safetyAlerts = val);
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Emergency Contacts
            _buildCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Emergency Contacts",
                      style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  for (int i = 0; i < contacts.length; i++)
                    ListTile(
                      leading: const Icon(Icons.person),
                      title: Text(contacts[i]["name"]!),
                      subtitle: Text(contacts[i]["phone"]!),
                      trailing: IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () {
                          // TODO: edit contact
                        },
                      ),
                    ),
                  const SizedBox(height: 10),
                  ElevatedButton.icon(
                    onPressed: () {
                      // TODO: add contact logic
                    },
                    icon: const Icon(Icons.add),
                    label: const Text("Add Contact"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      minimumSize: const Size(double.infinity, 48),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Account Options
            _buildCard(
              child: Column(
                children: [
                  ListTile(
                    title: const Text("Edit Profile"),
                    onTap: () {},
                  ),
                  ListTile(
                    title: const Text("Change Password"),
                    onTap: () {},
                  ),
                  ListTile(
                    title: const Text("Log Out"),
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // ✅ Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        onTap: (index) {
          // TODO: navigate to pages
        },
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.dashboard), label: "Dashboard"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  // Reusable Trip Row
  Widget _tripDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.blue),
          const SizedBox(width: 8),
          Text("$label: ",
              style: const TextStyle(fontWeight: FontWeight.w500)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  // Reusable Card
  Widget _buildCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
              color: Colors.black12, blurRadius: 6, offset: Offset(0, 4))
        ],
      ),
      child: child,
    );
  }
}
