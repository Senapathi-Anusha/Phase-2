import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: LocationSelectorScreen(),
    debugShowCheckedModeBanner: false,
  ));
}

class LocationSelectorScreen extends StatelessWidget {
  const LocationSelectorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {},
        ),
        title: const Text(
          'Select Location',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // Search box
            TextField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: "Enter location",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Current location button
            OutlinedButton.icon(
              icon: const Icon(Icons.my_location_outlined),
              label: const Text("Current Location"),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                side: const BorderSide(color: Colors.orangeAccent),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {},
            ),

            const SizedBox(height: 24),

            // Popular country
            const Text(
              "Popular country",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 12),
            _buildLocationButton(
                "Berlin", "Brandenburg Gate, Pariser Platz, 10117 Berlin"),
            _buildLocationButton(
                "Munich", "Marienplatz 1, 80331 München"),
            _buildLocationButton(
                "Hamburg", "Speicherstadt, Am Sandtorkai 36, 20457 Hamburg"),

            const SizedBox(height: 24),

            // Recent
            const Text(
              "Recent",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 12),
            _buildLocationButton(
                "Frankfurt", "Römerberg 27, 60311 Frankfurt am Main"),
            _buildLocationButton(
                "Cologne (Köln)", "Cologne Cathedral, Domkloster 4, 50667 Köln"),

            const SizedBox(height: 24),

            // Map image
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                'https://maps.googleapis.com/maps/api/staticmap?center=Birmingham,UK&zoom=12&size=600x300&key=YOUR_API_KEY',
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 180,
                  color: Colors.grey[300],
                  child: const Center(
                    child: Text("Map preview unavailable"),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationButton(String title, String subtitle) {
    return TextButton(
      style: TextButton.styleFrom(
        foregroundColor: Colors.black,
        padding: const EdgeInsets.symmetric(vertical: 10),
        alignment: Alignment.centerLeft,
      ),
      onPressed: () {},
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.location_on_outlined, color: Colors.black54),
              const SizedBox(width: 8),
              Text(
                title,
                style:
                const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 32, top: 2),
            child: Text(
              subtitle,
              style: const TextStyle(fontSize: 13, color: Colors.black54),
            ),
          ),
        ],
      ),
    );
  }
}
