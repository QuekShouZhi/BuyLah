/// Voice input. The real implementation will use the `speech_to_text` plugin.
abstract class SpeechService {
  /// Listens once and returns the recognised text.
  Future<String> listenOnce();
}
