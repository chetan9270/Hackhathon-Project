import 'package:flutter/material.dart';
import 'TripPlanner.dart';

class ItineraryFormPage extends StatefulWidget {
  @override
  _ItineraryFormPageState createState() => _ItineraryFormPageState();
}

class _ItineraryFormPageState extends State<ItineraryFormPage> {
  final TextEditingController destinationController = TextEditingController();
  final TextEditingController durationController = TextEditingController();
  final TextEditingController budgetController = TextEditingController();

  // Interests checkboxes
  bool history = false;
  bool nature = false;
  bool food = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          "Plan your smart trip to\nBaramati",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
          textAlign: TextAlign.center,
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Destination
            const Text("Destination"),
            const SizedBox(height: 6),
            TextField(
              controller: destinationController,
              decoration: InputDecoration(
                hintText: "e.g., Baramati City Center",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Trip Duration
            const Text("Trip Duration"),
            const SizedBox(height: 6),
            TextField(
              controller: durationController,
              decoration: InputDecoration(
                hintText: "e.g., 3 days, 2 nights",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Budget
            const Text("Budget (INR)"),
            const SizedBox(height: 6),
            TextField(
              controller: budgetController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "e.g., 15,000",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Interests
            const Text(
              "Interests",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            Row(
              children: [
                Expanded(
                  child: CheckboxListTile(
                    value: history,
                    onChanged: (val) {
                      setState(() => history = val ?? false);
                    },
                    title: const Text("History"),
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                ),
                Expanded(
                  child: CheckboxListTile(
                    value: nature,
                    onChanged: (val) {
                      setState(() => nature = val ?? false);
                    },
                    title: const Text("Nature"),
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                ),
              ],
            ),
            CheckboxListTile(
              value: food,
              onChanged: (val) {
                setState(() => food = val ?? false);
              },
              title: const Text("Food"),
              controlAffinity: ListTileControlAffinity.leading,
            ),

            const Spacer(),

            // Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                onPressed: () {
                  // Navigate to itinerary page
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ItineraryPage(),
                    ),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Generating your itinerary..."),
                    ),
                  );
                },
                child: const Text(
                  "Generate My Curated Itinerary",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
