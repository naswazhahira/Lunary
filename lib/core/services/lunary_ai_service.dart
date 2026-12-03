import 'package:firebase_ai/firebase_ai.dart';

class LunaryAiService {
  static const String _modelName = 'gemini-3.5-flash-lite';

  ChatSession? _chatSession;
  String? _currentSystemPrompt;

  String _buildSystemInstruction(String lang, {String? cycleContext}) {
    final isId = lang.trim().toLowerCase().startsWith('id');
    final langRule = isId
        ? 'Selalu jawab dalam Bahasa Indonesia yang ramah, jelas, dan empatik.'
        : 'Always reply in friendly, clear, and empathetic English.';

    final contextPart = (cycleContext != null && cycleContext.trim().isNotEmpty)
        ? '\nKonteks pengguna saat ini: $cycleContext'
        : '';

    return '''
Kamu adalah Lunary AI, asisten edukasi kesehatan menstruasi dan siklus di aplikasi Lunary.
$langRule
Tulis jawaban dalam teks biasa yang rapi tanpa simbol Markdown seperti tanda bintang (* atau **), pagar (#), atau backtick (`). Gunakan baris baru atau tanda strip (-) bila perlu membuat poin.
Berikan informasi edukatif yang mudah dipahami, bukan diagnosis atau saran medis resmi. Jika ada gejala berat atau mengkhawatirkan, sarankan berkonsultasi dengan tenaga medis profesional.$contextPart
'''.trim();
  }

  GenerativeModel _createModel(String systemPrompt) {
    return FirebaseAI.googleAI().generativeModel(
      model: _modelName,
      systemInstruction: Content.system(systemPrompt),
    );
  }

  void _ensureSession(String lang, {String? cycleContext}) {
    final desiredPrompt = _buildSystemInstruction(lang, cycleContext: cycleContext);
    if (_chatSession == null || _currentSystemPrompt != desiredPrompt) {
      _currentSystemPrompt = desiredPrompt;
      final model = _createModel(desiredPrompt);
      _chatSession = model.startChat();
    }
  }

  Stream<String> sendStream(
      String prompt,
      String lang, {
        String? cycleContext,
      }) async* {
    final trimmed = prompt.trim();
    if (trimmed.isEmpty) return;

    _ensureSession(lang, cycleContext: cycleContext);
    final session = _chatSession!;

    final responseStream = session.sendMessageStream(Content.text(trimmed));
    await for (final chunk in responseStream) {
      final text = chunk.text;
      if (text != null && text.isNotEmpty) {
        yield text;
      }
    }
  }

  void reset() {
    _chatSession = null;
    _currentSystemPrompt = null;
  }
}