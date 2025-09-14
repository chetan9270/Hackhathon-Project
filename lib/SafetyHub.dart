import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Safety Hub',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const SafetyHubPage(),
    );
  }
}

/// ---------------- Safety Hub Page ----------------
class SafetyHubPage extends StatelessWidget {
  const SafetyHubPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text("Safety Hub"),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            /// SOS Button
            GestureDetector(
              onLongPress: () {
                // TODO: Add emergency call action
              },
              child: Column(
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Text(
                        "SOS",
                        style: TextStyle(
                          fontSize: 32,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Long press to activate emergency call",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            /// Recent Safety Alerts
            _buildSectionTitle("Recent Safety Alerts"),
            const SizedBox(height: 8),
            Column(
              children: alerts
                  .map((alert) => SafetyAlertCard(alert: alert))
                  .toList(),
            ),

            const SizedBox(height: 24),

            /// Emergency Contacts
            _buildSectionTitle("Emergency Contacts"),
            const SizedBox(height: 8),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.2,
              children: contacts
                  .map((contact) => EmergencyContactCard(contact: contact))
                  .toList(),
            ),

            const SizedBox(height: 16),

            /// My Digital ID Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  // TODO: Navigate to Digital ID page
                },
                icon: const Icon(Icons.badge),
                label: const Text("My Digital ID"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}

/// ---------------- Models ----------------
class SafetyAlert {
  final String title;
  final String message;
  final String time;
  final String type; // Critical, Warning, Info

  SafetyAlert({
    required this.title,
    required this.message,
    required this.time,
    required this.type,
  });
}

class EmergencyContact {
  final String name;
  final String role;
  final String imageUrl;
  final VoidCallback onCall;

  EmergencyContact({
    required this.name,
    required this.role,
    required this.imageUrl,
    required this.onCall,
  });
}

/// ---------------- Dummy Data ----------------
List<SafetyAlert> alerts = [
  SafetyAlert(
    title: "Geo-fencing Alert",
    message:
    "You have entered a high-risk zone near Old Town market. Exercise caution.",
    time: "5 mins ago",
    type: "Critical",
  ),
  SafetyAlert(
    title: "Weather Warning",
    message: "Heavy rain expected in mountain regions. Seek shelter.",
    time: "30 mins ago",
    type: "Warning",
  ),
  SafetyAlert(
    title: "Advisory Update",
    message: "New local health guidelines released for public gatherings.",
    time: "1 hour ago",
    type: "Info",
  ),
];

List<EmergencyContact> contacts = [
  EmergencyContact(
    name: "Sarah Connor",
    role: "Local Emergency",
    imageUrl: "https://via.placeholder.com/150",
    onCall: () {
      // TODO: Call Sarah
    },
  ),
  EmergencyContact(
    name: "John Smith",
    role: "Embassy Contact",
    imageUrl: "https://via.placeholder.com/150",
    onCall: () {
      // TODO: Call John
    },
  ),
  EmergencyContact(
    name: "Maria Garcia",
    role: "Travel Agent",
    imageUrl: "https://via.placeholder.com/150",
    onCall: () {
      // TODO: Call Maria
    },
  ),
  EmergencyContact(
    name: "Local Police",
    role: "Emergency Services",
    imageUrl: "https://via.placeholder.com/150",
    onCall: () {
      // TODO: Call Police
    },
  ),
];

/// ---------------- Widgets ----------------
class SafetyAlertCard extends StatelessWidget {
  final SafetyAlert alert;

  const SafetyAlertCard({super.key, required this.alert});

  Color _getColor(String type) {
    switch (type) {
      case "Critical":
        return Colors.red;
      case "Warning":
        return Colors.orange;
      case "Info":
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  IconData _getIcon(String type) {
    switch (type) {
      case "Critical":
        return Icons.location_on;
      case "Warning":
        return Icons.warning_amber_rounded;
      case "Info":
        return Icons.info;
      default:
        return Icons.notifications;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _getColor(alert.type).withOpacity(0.2),
          child: Icon(
            _getIcon(alert.type),
            color: _getColor(alert.type),
          ),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(alert.title,
                style:
                const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            Text(
              alert.type,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: _getColor(alert.type),
              ),
            ),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(alert.message),
            const SizedBox(height: 4),
            Text(alert.time, style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

class EmergencyContactCard extends StatelessWidget {
  final EmergencyContact contact;

  const EmergencyContactCard({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 28,
            backgroundImage: NetworkImage(contact.imageUrl),
          ),
          const SizedBox(height: 8),
          Text(contact.name,
              style:
              const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          Text(contact.role, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 6),
          IconButton(
            onPressed: contact.onCall,
            icon: const Icon(Icons.call, color: Colors.blue),
          ),
        ],
      ),
    );
  }
}
