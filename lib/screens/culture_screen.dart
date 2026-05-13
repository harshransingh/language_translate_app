import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:carousel_slider/carousel_slider.dart';

class CultureScreen extends StatefulWidget {
  const CultureScreen({super.key});
  @override
  _CultureScreenState createState() => _CultureScreenState();
}

class _CultureScreenState extends State<CultureScreen> {
  final FlutterTts _tts = FlutterTts();
  final TextEditingController _searchController = TextEditingController();

  List<Map<String, dynamic>> allFestivals = [];
  List<Map<String, dynamic>> filteredFestivals = [];

  @override
  void initState() {
    super.initState();
    allFestivals = [
      {
        'images': ['assets/images/ganesh.jpeg', 'assets/images/ganesh1.jpg'],
        'titleEng': 'Ganesh Chaturthi',
        'titleMarathi': 'गणेश चतुर्थी',
        'descEng':
        'Ganesh Chaturthi, also known as Vinayaka Chaturthi, is a Hindu festival celebrating the birth of Lord Ganesha, the deity of wisdom and prosperity.',
        'descMarathi':
        'गणेश चतुर्थी, ज्याला विनायक चतुर्थी असेही म्हणतात, हा एक हिंदू सण आहे जो ज्ञान आणि समृद्धीचे देवता भगवान गणेश यांच्या जन्माचा उत्सव साजरा करतो .',
      },
      {
        'images': ['assets/images/diwali.jpg', 'assets/images/diwali1.jpg'],
        'titleEng': 'Diwali',
        'titleMarathi': 'दिवाळी',
        'descEng':
        'Diwali Festival, also known as Deepavali, is a five-day festival of lights celebrated in India and by the Indian diaspora worldwide, marking the victory of good over evil. ',
        'descMarathi':
        'दिवाळी, ज्याला दीपावली असेही म्हणतात, हा पाच दिवसांचा प्रकाशोत्सव आहे जो भारतात आणि जगभरातील भारतीय समुदायाद्वारे साजरा केला जातो, जो वाईटावर चांगल्याचा विजय दर्शवितो .',
      },
    ];
    filteredFestivals = List.from(allFestivals);
    _searchController.addListener(_filterFestivals);
  }

  void _filterFestivals() {
    String query = _searchController.text.toLowerCase();
    setState(() {
      filteredFestivals = allFestivals.where((festival) {
        return festival['titleEng'].toLowerCase().contains(query) ||
            festival['titleMarathi'].toLowerCase().contains(query);
      }).toList();
    });
  }

  /// 🔊 Reusable function for speaking text
  Future<void> _speak(String text, String langCode) async {
    try {
      await _tts.stop();

      if (langCode == "mr-IN") {
        // ✅ Force Google TTS Marathi voice
        await _tts.setLanguage("mr-IN");
        await _tts.setVoice({
          "name": "hi-in-x-hia-local", // works for Marathi
          "locale": "mr-IN",
        });
      } else {
        await _tts.setLanguage(langCode);
      }

      await _tts.setSpeechRate(0.45);
      await _tts.setPitch(1.0);
      await _tts.speak(text);
    } catch (e) {
      print("TTS error: $e");
    }
  }

  @override
  void dispose() {
    _tts.stop();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9D7),
      appBar: AppBar(
        backgroundColor: const Color(0xFF850F8D),
        title: const Text(
          'Cultural Festivals',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: ListView(
          children: [
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFE49BFF),
                borderRadius: BorderRadius.circular(15),
              ),
              child: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  hintText: 'Search Culture/Festival...',
                  hintStyle: TextStyle(color: Colors.white),
                  border: InputBorder.none,
                  prefixIcon: Icon(Icons.search, color: Colors.white),
                  contentPadding: EdgeInsets.all(15),
                ),
                style: const TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),
            ...filteredFestivals.map((festival) => Padding(
              padding: const EdgeInsets.only(bottom: 30),
              child: buildFestivalSection(
                imageList: festival['images'],
                titleEng: festival['titleEng'],
                titleMarathi: festival['titleMarathi'],
                descEng: festival['descEng'],
                descMarathi: festival['descMarathi'],
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget buildFestivalSection({
    required List<String> imageList,
    required String titleEng,
    required String titleMarathi,
    required String descEng,
    required String descMarathi,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CarouselSlider(
          items: imageList
              .map((image) => ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(image,
                fit: BoxFit.cover, width: double.infinity),
          ))
              .toList(),
          options: CarouselOptions(
            height: 200,
            autoPlay: true,
            enlargeCenterPage: true,
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: Text(
                titleEng,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF850F8D),
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.volume_up, color: Color(0xFFC738BD)),
              onPressed: () => _speak(titleEng, "en-IN"),
            )
          ],
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                titleMarathi,
                style: const TextStyle(
                  fontSize: 20,
                  color: Color(0xFF850F8D),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.volume_up, color: Color(0xFFC738BD)),
              onPressed: () => _speak(titleMarathi, "mr-IN"),
            )
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: Text(
                descEng,
                style: const TextStyle(fontSize: 16, color: Colors.black),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.volume_up, color: Color(0xFFC738BD)),
              onPressed: () => _speak(descEng, "en-IN"),
            )
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: Text(
                descMarathi,
                style: const TextStyle(fontSize: 16, color: Colors.black),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.volume_up, color: Color(0xFFC738BD)),
              onPressed: () => _speak(descMarathi, "mr-IN"),
            )
          ],
        ),
      ],
    );
  }
}
