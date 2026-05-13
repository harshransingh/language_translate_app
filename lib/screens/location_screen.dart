import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  GoogleMapController? _mapController;
  TextEditingController _destinationController = TextEditingController();
  Position? _currentPosition;
  LatLng? _destination;
  double? _distanceInKm;
  Duration? _duration;

  final Color purpleDark = Color(0xFF850F8D);
  final Color purpleMid = Color(0xFFC738BD);
  final Color purpleLight = Color(0xFFE49BFF);
  final Color yellowish = Color(0xFFF8F9D7);

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  void _getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() => _currentPosition = position);
  }

  void _calculateDistanceAndTime() async {
    if (_currentPosition == null || _destination == null) return;

    double distanceInMeters = Geolocator.distanceBetween(
      _currentPosition!.latitude,
      _currentPosition!.longitude,
      _destination!.latitude,
      _destination!.longitude,
    );

    setState(() {
      _distanceInKm = distanceInMeters / 1000;
      _duration = Duration(minutes: (_distanceInKm! * 2).round()); // approx.
    });
  }

  void _onMapTap(LatLng latLng) {
    setState(() {
      _destination = latLng;
    });
    _calculateDistanceAndTime();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: yellowish,
      body: SafeArea(
        child: Column(
          children: [
            // 🔍 Destination Search
            Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                controller: _destinationController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: purpleLight,
                  hintText: "Enter Destination",
                  prefixIcon: Icon(Icons.search, color: purpleDark),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            // 🗺️ Map
            Expanded(
              child: _currentPosition == null
                  ? Center(child: CircularProgressIndicator(color: purpleDark))
                  : GoogleMap(
                onMapCreated: (controller) => _mapController = controller,
                initialCameraPosition: CameraPosition(
                  target: LatLng(
                    _currentPosition!.latitude,
                    _currentPosition!.longitude,
                  ),
                  zoom: 14,
                ),
                markers: {
                  Marker(
                    markerId: MarkerId("current"),
                    position: LatLng(
                      _currentPosition!.latitude,
                      _currentPosition!.longitude,
                    ),
                    infoWindow: InfoWindow(title: "You"),
                    icon: BitmapDescriptor.defaultMarkerWithHue(
                        BitmapDescriptor.hueMagenta),
                  ),
                  if (_destination != null)
                    Marker(
                      markerId: MarkerId("destination"),
                      position: _destination!,
                      infoWindow: InfoWindow(title: "Destination"),
                      icon: BitmapDescriptor.defaultMarkerWithHue(
                          BitmapDescriptor.hueRose),
                    ),
                },
                onTap: _onMapTap,
              ),
            ),

            // 📏 Distance and Time
            if (_distanceInKm != null && _duration != null)
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      "Distance: ${_distanceInKm!.toStringAsFixed(2)} km",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: purpleDark,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Time Required: ${_duration!.inMinutes} minutes",
                      style: TextStyle(
                        fontSize: 16,
                        color: purpleMid,
                      ),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        // Implement navigation or directions feature
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: purpleDark,
                        padding:
                        EdgeInsets.symmetric(horizontal: 50, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text(
                        "Start",
                        style: TextStyle(
                          color: yellowish,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
