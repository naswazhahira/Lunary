import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../core/widgets/app_profile_avatar.dart';
import '../../../core/routing/app_navigation.dart';
import '../../../core/providers/cycle_provider.dart';
import '../../../core/localization/app_strings.dart';

class _ChatMessage {
  final String text;
  final bool isUser;
  final bool isWelcome;
  const _ChatMessage({
    required this.text,
    required this.isUser,
    this.isWelcome = false,
  });
}

class LunaryAiScreen extends StatefulWidget {
  const LunaryAiScreen({Key? key}) : super(key: key);

  @override
  State<LunaryAiScreen> createState() => _LunaryAiScreenState();
}

class _LunaryAiScreenState extends State<LunaryAiScreen> {
  final TextEditingController _inputController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<_ChatMessage> _messages = [];
  bool _isTyping = false;

  static const List<String> _suggestionKeys = [
    'ai_sug_phase',
    'ai_sug_next',
    'ai_sug_fertile',
    'ai_sug_cramps',
    'ai_sug_food',
    'ai_sug_mood',
  ];

  @override
  void initState() {
    super.initState();
    // Teks sambutan diterjemahkan saat dirender (lihat _buildBubble)
    _messages.add(const _ChatMessage(isUser: false, text: '', isWelcome: true));
  }

  @override
  void dispose() {
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  Future<void> _send(String raw) async {
    final text = raw.trim();
    if (text.isEmpty || _isTyping) return;

    setState(() {
      _messages.add(_ChatMessage(text: text, isUser: true));
      _isTyping = true;
    });
    _inputController.clear();
    _scrollToBottom();

    // Simulasi AI "berpikir"
    await Future.delayed(const Duration(milliseconds: 1400));
    if (!mounted) return;

    final reply = _generateReply(text);
    setState(() {
      _isTyping = false;
      _messages.add(_ChatMessage(text: reply, isUser: false));
    });
    _scrollToBottom();
  }

  bool _has(String text, List<String> keys) => keys.any((k) => text.contains(k));

  String _displayName() {
    final fullName = (globalUserData?['name'] ?? '').trim();
    if (!isUserLoggedIn || fullName.isEmpty) return context.trRead('there');
    return fullName.split(' ').first;
  }

  String _phaseName(CyclePhase phase) => context.trRead('phase_${phase.name}');

  String _phaseTip(CyclePhase phase) => context.trRead('ai_tip_${phase.name}');

  String _generateReply(String input) {
    final cycle = context.read<CycleProvider>();
    final t = input.toLowerCase();
    final hasData = cycle.hasCycleData;
    final phase = cycle.currentPhase;
    final label = _phaseName(phase);
    final day = cycle.currentCycleDay;
    final daysLeft = cycle.daysUntilNextPeriod;
    String tr(String key, [Map<String, String>? args]) => context.trRead(key, args);

    // Makanan & kram dicek lebih dulu: "Foods for my phase" mengandung kata "phase",
    // dan "kram haid" mengandung kata "haid".
    if (_has(t, ['food', 'eat', 'diet', 'nutrition', 'makan', 'nutrisi', 'gizi'])) {
      return tr('ai_food_${phase.name}');
    }

    if (_has(t, ['cramp', 'pain', 'kram', 'nyeri', 'hurt', 'ache', 'sakit'])) {
      return tr('ai_cramps');
    }

    if (_has(t, ['phase', 'fase', 'where am i', 'today', 'hari ini'])) {
      if (!hasData) return tr('ai_phase_nodata');
      return tr('ai_phase_now', {
        'phase': label,
        'day': '$day',
        'tip': _phaseTip(phase),
      });
    }

    if (_has(t, ['next period', 'when is my', 'haid', 'late', 'due', 'berikutnya', 'kapan', 'terlambat', 'telat'])) {
      if (!hasData || daysLeft == null) return tr('ai_next_nodata');
      if (daysLeft == 0) return tr('ai_next_today');
      return tr(daysLeft == 1 ? 'ai_next_in_one' : 'ai_next_in_many', {'n': '$daysLeft'});
    }

    if (_has(t, ['fertile', 'pregnan', 'ovulat', 'subur', 'hamil', 'ovulasi'])) {
      if (!hasData) return tr('ai_fertile_nodata');
      if (phase == CyclePhase.fertile) return tr('ai_fertile_yes');
      return tr('ai_fertile_no', {'phase': label});
    }

    if (_has(t, ['mood', 'sad', 'anxious', 'anxiety', 'stress', 'emotion', 'irritable', 'pms', 'sedih', 'cemas', 'stres', 'emosi'])) {
      return tr('ai_mood');
    }

    if (_has(t, ['exercise', 'workout', 'yoga', 'sport', 'olahraga', 'latihan'])) {
      return tr('ai_exercise', {'phase': label, 'tip': _phaseTip(phase)});
    }

    if (_has(t, ['sleep', 'tired', 'fatigue', 'tidur', 'lelah', 'capek'])) {
      return tr('ai_sleep');
    }

    if (_has(t, ['hello', 'hi', 'hey', 'halo', 'thanks', 'thank', 'terima kasih'])) {
      return tr('ai_hello', {'name': _displayName()});
    }

    return tr('ai_fallback');
  }

  @override
  Widget build(BuildContext context) {
    final keyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;
    // Supaya layar digambar ulang saat tema berganti
    context.watchTheme();

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(child: _buildMessageList()),
              _buildSuggestions(),
              _buildInputBar(),
              if (!keyboardOpen)
                AppBottomNavBar(
                  currentTab: AppNavTab.lunaryAi,
                  onTabSelected: (tab) {
                    if (tab == AppNavTab.lunaryAi) return;
                    handleAppNavTap(context, tab);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
      child: Row(
        children: [
          _aiAvatar(size: 44),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Lunary AI',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkText,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  context.tr('ai_subtitle'),
                  style: const TextStyle(fontSize: 12, color: AppColors.darkerSubText),
                ),
              ],
            ),
          ),
          AppProfileAvatar(onTap: () => handleAppNavTap(context, AppNavTab.profile)),
        ],
      ),
    );
  }

  Widget _aiAvatar({double size = 32}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
      ),
      child: Center(
        child: SizedBox(
          width: size * 0.55,
          height: size * 0.55,
          child: CustomPaint(
            painter: LunaryCrescentPainter(baseColor: AppColors.navActive),
          ),
        ),
      ),
    );
  }

  Widget _buildMessageList() {
    final itemCount = _messages.length + (_isTyping ? 1 : 0);

    return ListView.builder(
      controller: _scrollController,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        if (index == _messages.length) return _buildTypingBubble();
        return _buildBubble(_messages[index]);
      },
    );
  }

  Widget _buildBubble(_ChatMessage msg) {
    final isUser = msg.isUser;
    final text = msg.isWelcome
        ? context.tr('ai_welcome', {'name': _displayName()})
        : msg.text;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isUser) ...[
            _aiAvatar(),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.75,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              decoration: BoxDecoration(
                color: isUser ? AppColors.primaryPink : Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(20),
                  topRight: const Radius.circular(20),
                  bottomLeft: Radius.circular(isUser ? 20 : 6),
                  bottomRight: Radius.circular(isUser ? 6 : 20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.4,
                  color: isUser ? Colors.white : AppColors.darkText,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypingBubble() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _aiAvatar(),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
                bottomLeft: Radius.circular(6),
                bottomRight: Radius.circular(20),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: const _TypingDots(),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestions() {
    final suggestions = _suggestionKeys.map((k) => context.tr(k)).toList();

    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        itemCount: suggestions.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          return GestureDetector(
            onTap: () => _send(suggestions[i]),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.primaryPurple.withOpacity(0.3)),
              ),
              child: Text(
                suggestions[i],
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryPurple,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInputBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(26),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: TextField(
                controller: _inputController,
                textInputAction: TextInputAction.send,
                onSubmitted: _send,
                style: const TextStyle(fontSize: 14, color: AppColors.darkText),
                decoration: InputDecoration(
                  hintText: context.tr('ai_hint'),
                  hintStyle: const TextStyle(fontSize: 14, color: AppColors.subText),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () => _send(_inputController.text),
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _isTyping ? AppColors.primaryPink.withOpacity(0.5) : AppColors.primaryPink,
              ),
              child: const Icon(Icons.send_rounded, color: Colors.white, size: 22),
            ),
          ),
        ],
      ),
    );
  }
}

/// Tiga titik animasi "sedang mengetik"
class _TypingDots extends StatefulWidget {
  const _TypingDots();

  @override
  State<_TypingDots> createState() => _TypingDotsState();
}

class _TypingDotsState extends State<_TypingDots> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            final wave = (math.sin(_controller.value * 2 * math.pi - i * 0.9) + 1) / 2;
            return Container(
              width: 7,
              height: 7,
              margin: EdgeInsets.only(right: i == 2 ? 0 : 5),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryPurple.withOpacity(0.3 + 0.7 * wave),
              ),
            );
          }),
        );
      },
    );
  }
}