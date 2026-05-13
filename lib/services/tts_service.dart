import 'package:flutter_tts/flutter_tts.dart';

class TtsService {
  final FlutterTts _tts = FlutterTts();
  bool _ready = false;

  Future<void> init({
    String language = 'en-IN',
    double rate = 0.45,
    double pitch = 1.0,
    double volume = 1.0,
  }) async {
    if (_ready) return;
    // Wait for completion callbacks so buttons behave predictably
    await _tts.awaitSpeakCompletion(true);
    await _tts.setLanguage(language);
    await _tts.setSpeechRate(rate);
    await _tts.setPitch(pitch);
    await _tts.setVolume(volume);
    _ready = true;
  }

  Future<void> speak(String text) async {
    if (text.trim().isEmpty) return;
    await init();
    await _tts.stop();      // flush previous audio (like QUEUE_FLUSH)
    await _tts.speak(text);
  }

  Future<void> stop() async => _tts.stop();

  Future<dynamic> getLanguages() => _tts.getLanguages();
  Future<dynamic> getVoices() => _tts.getVoices();


  void dispose() {
    _tts.stop(); // good enough; plugin cleans up the engine
  }
}
