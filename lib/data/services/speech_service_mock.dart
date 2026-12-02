import 'speech_service.dart';

/// Pretends to listen, then returns a fixed phrase. Swap for a real
/// `speech_to_text` implementation (needs the microphone permission).
class SpeechServiceMock implements SpeechService {
  const SpeechServiceMock();

  @override
  Future<String> listenOnce() async {
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    return 'What can I cook with this?';
  }
}
