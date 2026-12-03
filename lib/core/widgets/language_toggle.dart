import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/locale_controller.dart';
import '../theme/app_colors.dart';

/// Tombol kecil "EN | ID" untuk ganti bahasa dari layar mana pun.
class LanguageToggle extends StatelessWidget {
  const LanguageToggle({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LocaleController>();

    Widget option(String code, String label) {
      final selected = lang.code == code;
      return GestureDetector(
        onTap: () => context.read<LocaleController>().setLanguage(code),
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: selected ? AppColors.primaryPurple : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: selected ? Colors.white : AppColors.darkerSubText,
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primaryPurple.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          option('en', 'EN'),
          option('id', 'ID'),
        ],
      ),
    );
  }
}