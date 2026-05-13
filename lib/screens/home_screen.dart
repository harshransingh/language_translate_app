import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class HomeScreen extends StatelessWidget {
  final FlutterTts _tts = FlutterTts();

  final List<Map<String, dynamic>> modules = [
    {
      "label": "Communication",
      "route": "/communication",
      "image": "assets/images/communication.png"
    },
    {
      "label": "Location",
      "route": "/location",
      "image": "assets/images/location.png"
    },
    {
      "label": "Food",
      "route": "/food",
      "image": "assets/images/food.png"
    },
    {
      "label": "Culture",
      "route": "/culture",
      "image": "assets/images/culture.png"
    },
    {
      "label": "Hotels",
      "route": "/hotels",
      "image": "assets/images/hotels.png"
    },
    {
      "label": "Famous Places",
      "route": "/famous_places",
      "image": "assets/images/famous_places.png"
    },
    {
      "label": "Nature",
      "route": "/nature",
      "image": "assets/images/nature.png"
    },
    {
      "label": "Market",
      "route": "/market",
      "image": "assets/images/market.png"
    },
    {
      "label": "Travel Types",
      "route": "/travel_types",
      "image": "assets/images/travel_types.png"
    },
  ];

  /// ✅ Replace MP3 playback with Flutter TTS
  void playAudio(String label) async {
    try {
      await _tts.setLanguage("en-IN");   // English (India), can change to 'hi-IN' etc.
      await _tts.setSpeechRate(0.45);    // Adjust speed
      await _tts.setPitch(1.0);          // Normal pitch
      await _tts.stop();                 // Stop any previous speech
      await _tts.speak(label);           // Speak the module label
    } catch (e) {
      print("Error with TTS: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF850F8D),
      body: SafeArea(
        child: Column(
          children: [
            // Communication Field
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, '/communication');
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 14, horizontal: 20),
                  decoration: BoxDecoration(
                    color: Color(0xFFE49BFF),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        offset: Offset(2, 4),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                  child: Text(
                    "Communication",
                    style: TextStyle(
                      color: Color(0xFFF8F9D7),
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            // Grid of Modules
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.1,
                  children: modules
                      .skip(1)
                      .map((module) => buildModule(
                    context,
                    module['label'],
                    module['route'],
                    module['image'],
                  ))
                      .toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildModule(
      BuildContext context, String label, String route, String imagePath) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, route);
      },
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  offset: Offset(2, 4),
                  blurRadius: 5,
                ),
              ],
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
          Positioned(
            bottom: 8,
            right: 8,
            child: GestureDetector(
              onTap: () {
                playAudio(label); // 🔊 Speak instead of playing mp3
              },
              child: Container(
                padding: EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white70,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.volume_up,
                  color: Color(0xFF850F8D),
                  size: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
