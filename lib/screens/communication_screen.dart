import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:audioplayers/audioplayers.dart';

class CommunicationScreen extends StatefulWidget {
  const CommunicationScreen({super.key});
  @override
  _CommunicationScreenState createState() => _CommunicationScreenState();
}

class _CommunicationScreenState extends State<CommunicationScreen> {
  String selectedFromLanguage = 'English';
  String selectedToLanguage = 'Hindi';
  String translatedText = 'Hello! How can I help you?';
  final AudioPlayer _audioPlayer = AudioPlayer();

  List<String> languages = [
    'English',
    'Hindi',
    'Spanish',
    'French',
    'German',
    'Chinese',
    'Marathi',
  ];

  void playText(String text) async {
    // TODO: Add TTS API integration
    print("Playing audio for: $text");
    // Example: await _audioPlayer.play(AssetSource("audio/hello.mp3"));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF850F8D),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Language Selection Row
              Row(
                children: [
                  Expanded(
                    child: _buildDropdown(
                      currentValue: selectedFromLanguage,
                      onChanged: (value) {
                        setState(() {
                          selectedFromLanguage = value;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Icon(Icons.compare_arrows, color: Colors.white),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildDropdown(
                      currentValue: selectedToLanguage,
                      onChanged: (value) {
                        setState(() {
                          selectedToLanguage = value;
                        });
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 60),

              // Record Button
              Center(
                child: GestureDetector(
                  onTap: () {
                    // TODO: Implement audio recording + translation
                    print("Start recording...");
                  },
                  child: Container(
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [Color(0xFFC738BD), Color(0xFFE49BFF)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 10,
                          offset: Offset(2, 4),
                        ),
                      ],
                    ),
                    child: const Icon(Icons.mic, color: Colors.white, size: 40),
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // Translated Text with Speaker Icon
              Container(
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F9D7),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(2, 3),
                    ),
                  ],
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        translatedText,
                        style: GoogleFonts.lato(
                          textStyle: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF850F8D),
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.volume_up, color: Color(0xFF850F8D)),
                      onPressed: () => playText(translatedText),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  // Reusable Dropdown Builder
  Widget _buildDropdown({
    required String currentValue,
    required ValueChanged<String> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFE49BFF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButton<String>(
        value: currentValue,
        isExpanded: true,
        underline: const SizedBox(),
        dropdownColor: const Color(0xFFE49BFF),
        style: const TextStyle(color: Color(0xFFF8F9D7), fontWeight: FontWeight.bold),
        items: languages
            .map((lang) => DropdownMenuItem(
          value: lang,
          child: Text(lang),
        ))
            .toList(),
        onChanged: (String? newValue) {
          if (newValue != null) {
            onChanged(newValue);
          }
        },
      ),
    );
  }
}
