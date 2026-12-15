import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'api_service.dart';

class VoiceService {
  final stt.SpeechToText _speech = stt.SpeechToText();
  bool _isAvailable = false;

  Future<bool> initialize() async {
    _isAvailable = await _speech.initialize();
    return _isAvailable;
  }

  Future<Map<String, dynamic>?> listenAndParse() async {
    if (!_isAvailable) {
      await initialize();
    }

    if (!_isAvailable) return null;

    String recognizedText = '';

    await _speech.listen(
      onResult: (result) {
        recognizedText = result.recognizedWords;
      },
      localeId: 'uz_UZ', // O'zbek tili
    );

    // 5 soniya kutish
    await Future.delayed(const Duration(seconds: 5));
    await _speech.stop();

    if (recognizedText.isEmpty) return null;

    // Serverga yuborib parse qilish
    final api = ApiService();
    return await api.parseVoice(recognizedText);
  }

  void stop() {
    _speech.stop();
  }
}
