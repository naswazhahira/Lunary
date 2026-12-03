import 'package:flutter/foundation.dart';
import '../models/chat_message.dart';
import '../services/lunary_ai_service.dart';

class AiChatProvider extends ChangeNotifier {
  final LunaryAiService _service = LunaryAiService();
  final List<ChatMessage> messages = [];

  bool isSending = false;
  bool hasError = false;
  String? errorMessage;

  int _sessionId = 0;
  bool _disposed = false;

  void _safeNotify() {
    if (!_disposed) notifyListeners();
  }

  bool _isIndonesian(String lang) =>
      lang.trim().toLowerCase().startsWith('id');

  Future<void> send(
      String text,
      String lang, {
        String? cycleContext,
      }) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty || isSending) return;

    final currentSession = ++_sessionId;
    final isId = _isIndonesian(lang);

    isSending = true;
    hasError = false;
    errorMessage = null;

    messages.add(ChatMessage(text: trimmed, isUser: true));
    messages.add(ChatMessage(text: '', isUser: false));
    _safeNotify();

    try {
      var buffer = '';
      await for (final chunk in _service.sendStream(
        trimmed,
        lang,
        cycleContext: cycleContext,
      )) {
        if (_disposed || currentSession != _sessionId) return;

        buffer += chunk;
        messages[messages.length - 1] = ChatMessage(
          text: buffer,
          isUser: false,
          time: messages.last.time,
        );
        _safeNotify();
      }

      if (_disposed || currentSession != _sessionId) return;

      if (buffer.trim().isEmpty) {
        final fallback = isId
            ? 'Maaf, saya belum bisa memberikan jawaban saat ini. Coba ulangi pertanyaanmu ya.'
            : 'Sorry, I could not generate a response right now. Please try asking again.';
        messages[messages.length - 1] = ChatMessage(
          text: fallback,
          isUser: false,
          time: messages.last.time,
        );
        _safeNotify();
      }
    } catch (e, st) {
      debugPrint('LUNARY_AI_ERROR: $e');
      debugPrintStack(stackTrace: st);

      if (_disposed || currentSession != _sessionId) return;

      hasError = true;
      errorMessage = kDebugMode
          ? 'Error AI: $e'
          : (isId
          ? 'Gagal terhubung ke Lunary AI. Periksa koneksi internetmu dan coba lagi.'
          : 'Failed to connect to Lunary AI. Please check your internet connection and try again.');

      if (messages.isNotEmpty &&
          !messages.last.isUser &&
          messages.last.text.isEmpty) {
        messages.removeLast();
      }
      _safeNotify();
    } finally {
      if (!_disposed && currentSession == _sessionId) {
        isSending = false;
        _safeNotify();
      }
    }
  }

  void clear() {
    _sessionId++;
    messages.clear();
    isSending = false;
    hasError = false;
    errorMessage = null;
    _service.reset();
    _safeNotify();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}