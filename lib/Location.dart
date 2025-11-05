import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Location Page',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.orange,
      ),
      debugShowCheckedModeBanner: false,
      home: const LocationPage(),
    );
  }
}

class LocationPage extends StatefulWidget {
  const LocationPage({super.key});

  @override
  State<LocationPage> createState() => _LocationPageState();
}

class _LocationPageState extends State<LocationPage> {
  late GoogleMapController mapController;

  final LatLng _center = const LatLng(52.5200, 13.4050); // Berlin

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back arrow
                IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.pop(context),
                ),
                const SizedBox(height: 10),

                // Search fields
                TextField(
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: 'Enter location',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Colors.orange),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  readOnly: true,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.my_location_outlined),
                    hintText: 'Current Location',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Colors.orange),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                const Text(
                  'Popular country',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),

                _locationItem('Berlin', 'Brandenburg Gate, Pariser Platz, 10117 Berlin'),
                _locationItem('Munich', 'Marienplatz 1, 80331 München'),
                _locationItem('Hamburg', 'Speicherstadt, Am Sandtorkai 36, 20457 Hamburg'),

                const SizedBox(height: 20),
                const Text(
                  'Recent',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),

                _recentItem('Frankfurt', 'Römerberg 27, 60311 Frankfurt am Main'),
                _recentItem('Cologne (Köln)', 'Cologne Cathedral, Domkloster 4, 50667 Köln'),

                const SizedBox(height: 20),

                // Map section
                SizedBox(
                  height: 250,
                  width: double.infinity,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: GoogleMap(
                      onMapCreated: _onMapCreated,
                      initialCameraPosition: CameraPosition(
                        target: _center,
                        zoom: 6.5,
                      ),
                      zoomControlsEnabled: false,
                      myLocationButtonEnabled: false,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _locationItem(String city, String address) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.search, color: Colors.black54),
      title: Text(city, style: const TextStyle(fontWeight: FontWeight.w500)),
      subtitle: Text(address, style: const TextStyle(color: Colors.grey)),
      onTap: () {},
    );
  }

  Widget _recentItem(String city, String address) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.access_time, color: Colors.black54),
      title: Text(city, style: const TextStyle(fontWeight: FontWeight.w500)),
      subtitle: Text(address, style: const TextStyle(color: Colors.grey)),
      onTap: () {},
    );
  }
}
