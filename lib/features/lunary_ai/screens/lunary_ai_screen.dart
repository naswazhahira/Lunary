import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/models/chat_message.dart';
import '../../../core/providers/ai_chat_provider.dart';
import '../../../core/providers/cycle_provider.dart';
import '../../../core/providers/locale_controller.dart';
import '../../../core/routing/app_navigation.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../core/widgets/app_profile_avatar.dart';
import '../../../core/localization/app_strings.dart';

class LunaryAiScreen extends StatefulWidget {
  const LunaryAiScreen({Key? key}) : super(key: key);

  @override
  State<LunaryAiScreen> createState() => _LunaryAiScreenState();
}

class _LunaryAiScreenState extends State<LunaryAiScreen> {
  final TextEditingController _inputController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  static const List<String> _suggestionKeys = [
    'ai_sug_phase',
    'ai_sug_next',
    'ai_sug_fertile',
    'ai_sug_cramps',
    'ai_sug_food',
    'ai_sug_mood',
  ];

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
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  String _displayName() {
    final fullName = (globalUserData?['name'] ?? '').trim();
    if (!isUserLoggedIn || fullName.isEmpty) return context.trRead('there');
    return fullName.split(' ').first;
  }

  String _buildCycleContext(CycleProvider cycle) {
    if (!cycle.hasCycleData) {
      return 'Data siklus belum diisi pengguna.';
    }
    final phaseLabel = context.trRead('phase_${cycle.currentPhase.name}');
    final day = cycle.currentCycleDay;
    final daysLeft = cycle.daysUntilNextPeriod;
    final nextInfo =
    daysLeft == null ? '' : ', perkiraan haid berikutnya $daysLeft hari lagi';
    return 'Fase saat ini: $phaseLabel, hari ke-$day siklus$nextInfo.';
  }

  Future<void> _send(String raw) async {
    final text = raw.trim();
    final chatProvider = context.read<AiChatProvider>();
    if (text.isEmpty || chatProvider.isSending) return;

    final lang = context.read<LocaleController>().locale.languageCode;
    final cycle = context.read<CycleProvider>();

    _inputController.clear();
    _scrollToBottom();

    await chatProvider.send(
      text,
      lang,
      cycleContext: _buildCycleContext(cycle),
    );

    if (!mounted) return;
    _scrollToBottom();

    if (chatProvider.hasError && chatProvider.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(chatProvider.errorMessage!)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final keyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;
    context.watchTheme();
    final chatProvider = context.watch<AiChatProvider>();

    final welcomeMessage = ChatMessage(
      text: context.tr('ai_welcome', {'name': _displayName()}),
      isUser: false,
    );

    final displayItems = <ChatMessage>[
      welcomeMessage,
      ...chatProvider.messages.where((m) => m.isUser || m.text.isNotEmpty),
    ];

    final showTypingDots = chatProvider.isSending &&
        (chatProvider.messages.isEmpty ||
            chatProvider.messages.last.isUser ||
            chatProvider.messages.last.text.isEmpty);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: _buildMessageList(displayItems, showTypingDots),
              ),
              _buildSuggestions(chatProvider.isSending),
              _buildInputBar(chatProvider.isSending),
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
                  style: const TextStyle(
                    fontSize: 10.5,
                    color: AppColors.darkerSubText,
                  ),
                ),
              ],
            ),
          ),
          AppProfileAvatar(
            onTap: () => handleAppNavTap(context, AppNavTab.profile),
          ),
        ],
      ),
    );
  }

  Widget _aiAvatar({double size = 32}) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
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

  Widget _buildMessageList(List<ChatMessage> items, bool showTypingDots) {
    final itemCount = items.length + (showTypingDots ? 1 : 0);

    return ListView.builder(
      controller: _scrollController,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        if (index == items.length) return _buildTypingBubble();
        return _buildBubble(items[index]);
      },
    );
  }

  Widget _buildFormattedText(String rawText, bool isUser) {
    final baseStyle = TextStyle(
      fontSize: 14,
      height: 1.4,
      color: isUser ? Colors.white : AppColors.darkText,
    );

    if (isUser) {
      return Text(rawText, style: baseStyle);
    }

    final spans = <TextSpan>[];
    final pattern = RegExp(r'(\*\*[^*\n]+?\*\*|\*[^*\n]+?\*)');
    int lastIndex = 0;

    for (final match in pattern.allMatches(rawText)) {
      if (match.start > lastIndex) {
        spans.add(
          TextSpan(
            text: rawText.substring(lastIndex, match.start).replaceAll('*', ''),
            style: baseStyle,
          ),
        );
      }

      final token = match.group(0)!;
      if (token.startsWith('**') && token.endsWith('**')) {
        spans.add(
          TextSpan(
            text: token.substring(2, token.length - 2),
            style: baseStyle.copyWith(fontWeight: FontWeight.bold),
          ),
        );
      } else if (token.startsWith('*') && token.endsWith('*')) {
        spans.add(
          TextSpan(
            text: token.substring(1, token.length - 1),
            style: baseStyle.copyWith(fontWeight: FontWeight.bold),
          ),
        );
      }

      lastIndex = match.end;
    }

    if (lastIndex < rawText.length) {
      spans.add(
        TextSpan(
          text: rawText.substring(lastIndex).replaceAll('*', ''),
          style: baseStyle,
        ),
      );
    }

    return RichText(
      text: TextSpan(children: spans, style: baseStyle),
    );
  }

  Widget _buildBubble(ChatMessage msg) {
    final isUser = msg.isUser;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment:
        isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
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
              child: _buildFormattedText(msg.text, isUser),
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

  Widget _buildSuggestions(bool isSending) {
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
            onTap: isSending ? null : () => _send(suggestions[i]),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.primaryPurple.withOpacity(0.3),
                ),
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

  Widget _buildInputBar(bool isSending) {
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
                onSubmitted: isSending ? null : _send,
                style: const TextStyle(fontSize: 14, color: AppColors.darkText),
                decoration: InputDecoration(
                  hintText: context.tr('ai_hint'),
                  hintStyle: const TextStyle(
                    fontSize: 14,
                    color: AppColors.subText,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: isSending ? null : () => _send(_inputController.text),
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSending
                    ? AppColors.primaryPink.withOpacity(0.5)
                    : AppColors.primaryPink,
              ),
              child: const Icon(
                Icons.send_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TypingDots extends StatefulWidget {
  const _TypingDots();

  @override
  State<_TypingDots> createState() => _TypingDotsState();
}

class _TypingDotsState extends State<_TypingDots>
    with SingleTickerProviderStateMixin {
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
            final wave =
                (math.sin(_controller.value * 2 * math.pi - i * 0.9) + 1) / 2;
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