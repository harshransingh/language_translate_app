import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class HotelsScreen extends StatefulWidget {
  const HotelsScreen({super.key});

  @override
  State<HotelsScreen> createState() => _HotelsScreenState();
}

class _HotelsScreenState extends State<HotelsScreen> {
  final FlutterTts _tts = FlutterTts();
  final TextEditingController _searchController = TextEditingController();

  final List<String> categories = [
    'All',
    'Luxurious',
    'Budget',
    'Restaurant',
    'Bar',
    'Lodging'
  ];
  String selectedCategory = 'All';

  final Color purpleDark = const Color(0xFF850F8D);
  final Color purpleMid = const Color(0xFFC738BD);
  final Color purpleLight = const Color(0xFFE49BFF);
  final Color yellowish = const Color(0xFFF8F9D7);

  /// 📢 Speak text with language + fallback
  Future<void> _speak(String text, String languageCode) async {
    try {
      await _tts.setLanguage(languageCode);
      await _tts.setSpeechRate(0.5);
      await _tts.setPitch(1.0);
      await _tts.awaitSpeakCompletion(true);

      // Try speaking in requested language
      var result = await _tts.speak(text);

      // ❌ If Marathi is not supported, fallback to English
      if (result == 0 && languageCode == "mr-IN") {
        await _tts.setLanguage("en-IN");
        await _tts.speak("Marathi voice not available. $text");
      }
    } catch (e) {
      print("TTS Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: yellowish,
      appBar: AppBar(
        backgroundColor: purpleDark,
        title: Text("Hotels", style: TextStyle(color: yellowish)),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔍 Search Bar
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                filled: true,
                fillColor: purpleLight,
                hintText: "Search hotels...",
                prefixIcon: Icon(Icons.search, color: purpleDark),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // 🧾 Filter Chips
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                String category = categories[index];
                bool selected = category == selectedCategory;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: selected,
                    labelStyle: TextStyle(
                      color: selected ? yellowish : purpleDark,
                      fontWeight: FontWeight.bold,
                    ),
                    selectedColor: purpleDark,
                    backgroundColor: purpleLight,
                    onSelected: (_) {
                      setState(() => selectedCategory = category);
                    },
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 10),

          // 🏨 Hotel Cards
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(12),
              children: [
                _buildHotelCard(
                  image: 'assets/images/sandeephotel.jpg',
                  nameEn: 'Hotel Sandeep',
                  nameMr: 'हॉटेल संदीप',
                  addressEn: 'Kedgaon, Ahilyanagar',
                  addressMr: 'केडगाव, अहिल्यानगर',
                ),
                _buildHotelCard(
                  image: 'assets/images/paradisehotel.jpg',
                  nameEn: 'Hotel Paradise',
                  nameMr: 'हॉटेल पॅराडाईज',
                  addressEn: 'Tilak Road, Ahilyanagar',
                  addressMr: 'टिळक रोड, अहिल्यानगर',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHotelCard({
    required String image,
    required String nameEn,
    required String nameMr,
    required String addressEn,
    required String addressMr,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 6,
      margin: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🖼 Hotel Image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Image.asset(image,
                height: 200, width: double.infinity, fit: BoxFit.cover),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🏨 Hotel Name (EN) + Speaker
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(nameEn,
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: purpleDark)),
                    IconButton(
                        onPressed: () => _speak(nameEn, "en-IN"),
                        icon: Icon(Icons.volume_up, color: purpleMid))
                  ],
                ),

                // 🏨 Hotel Name (MR) + Speaker
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(nameMr,
                        style: TextStyle(
                            fontSize: 16,
                            color: purpleDark,
                            fontWeight: FontWeight.w500)),
                    IconButton(
                        onPressed: () => _speak(nameMr, "mr-IN"),
                        icon: Icon(Icons.volume_up, color: purpleMid))
                  ],
                ),

                const SizedBox(height: 8),

                // 📍 Address (EN) + Speaker
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(addressEn,
                        style: TextStyle(fontSize: 14, color: purpleDark)),
                    IconButton(
                        onPressed: () => _speak(addressEn, "en-IN"),
                        icon: Icon(Icons.volume_up, color: purpleMid))
                  ],
                ),

                // 📍 Address (MR) + Speaker
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(addressMr,
                        style: TextStyle(fontSize: 14, color: purpleDark)),
                    IconButton(
                        onPressed: () => _speak(addressMr, "mr-IN"),
                        icon: Icon(Icons.volume_up, color: purpleMid))
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
