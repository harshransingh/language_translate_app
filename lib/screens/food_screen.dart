import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class FoodScreen extends StatefulWidget {
  const FoodScreen({super.key});
  @override
  _FoodScreenState createState() => _FoodScreenState();
}

class _FoodScreenState extends State<FoodScreen> {
  final FlutterTts _tts = FlutterTts();
  TextEditingController _searchController = TextEditingController();

  List<Map<String, String>> allFoods = [
    {
      "image": "assets/images/vadapav.jpg",
      "english": "Vada Pav",
      "marathi": "वडा पाव",
    },
    {
      "image": "assets/images/bhel.jpg",
      "english": "Bhel",
      "marathi": "भेळ",
    },
    {
      "image": "assets/images/misal.jpg",
      "english": "Misal",
      "marathi": "मिसळ",
    },
    {
      "image": "assets/images/pavbhaji.jpg",
      "english": "Pav Bhaji",
      "marathi": "पाव भाजी",
    },
    // Add more food items similarly
  ];

  List<Map<String, String>> filteredFoods = [];

  @override
  void initState() {
    super.initState();
    filteredFoods = allFoods;
    _searchController.addListener(_filterFoods);
  }

  void _filterFoods() {
    String query = _searchController.text.toLowerCase();
    setState(() {
      filteredFoods = allFoods.where((item) {
        return item['english']!.toLowerCase().contains(query) ||
            item['marathi']!.contains(query);
      }).toList();
    });
  }

  /// 🔊 Unified TTS function with Marathi fix
  Future<void> _speak(String text, String languageCode) async {
    try {
      await _tts.stop();

      if (languageCode == "mr-IN") {
        // ✅ Force Google TTS Marathi voice
        await _tts.setLanguage("mr-IN");
        await _tts.setVoice({
          "name": "hi-in-x-hia-local", // Google Indic voice works for Marathi
          "locale": "mr-IN",
        });
      } else {
        await _tts.setLanguage(languageCode);
      }

      await _tts.setSpeechRate(0.45);
      await _tts.setPitch(1.0);
      await _tts.speak(text);
    } catch (e) {
      print("TTS error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F9D7),
      appBar: AppBar(
        backgroundColor: Color(0xFF850F8D),
        title: Text(
          'Famous Foods',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFFF8F9D7),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search Bar
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Color(0xFFE49BFF),
                borderRadius: BorderRadius.circular(20),
              ),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: "Search food...",
                  border: InputBorder.none,
                  icon: Icon(Icons.search, color: Color(0xFF850F8D)),
                ),
              ),
            ),
            SizedBox(height: 16),

            // Food List
            Expanded(
              child: ListView.builder(
                itemCount: filteredFoods.length,
                itemBuilder: (context, index) {
                  final food = filteredFoods[index];
                  return Card(
                    elevation: 4,
                    margin: EdgeInsets.only(bottom: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: LinearGradient(
                          colors: [Color(0xFFC738BD), Color(0xFFE49BFF)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(
                                food['image']!,
                                width: 80,
                                height: 80,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          food['english']!,
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFFF8F9D7),
                                          ),
                                        ),
                                      ),
                                      IconButton(
                                        icon: Icon(Icons.volume_up,
                                            color: Colors.white),
                                        onPressed: () {
                                          _speak(food['english']!, "en-IN");
                                        },
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          food['marathi']!,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFFF8F9D7),
                                          ),
                                        ),
                                      ),
                                      IconButton(
                                        icon: Icon(Icons.volume_up,
                                            color: Colors.white),
                                        onPressed: () {
                                          _speak(food['marathi']!, "mr-IN");
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
