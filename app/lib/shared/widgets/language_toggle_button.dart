import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/localization/localization_provider.dart';

class LanguageToggleButton extends StatelessWidget {
  final bool isLight; // For dark/blue backgrounds (e.g., HomeHeader, WelcomeScreen)
  final bool compact; // Just icon + code like "EN" / "عربي"
  final VoidCallback? onToggled;

  const LanguageToggleButton({
    super.key,
    this.isLight = false,
    this.compact = false,
    this.onToggled,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.watch<LocalizationProvider>();
    final isAr = l10n.isArabic;
    // When current language is Arabic, the button offers to switch to English (and vice versa)
    final targetLabel = compact
        ? (isAr ? 'EN' : 'عربي')
        : (isAr ? 'English' : 'العربية');

    final bgColor = isLight
        ? Colors.white.withOpacity(0.18)
        : const Color(0xFFEFF6FF);

    final borderColor = isLight
        ? Colors.white.withOpacity(0.35)
        : const Color(0xFFBFDBFE);

    final textColor = isLight ? Colors.white : const Color(0xFF2563EB);
    final iconColor = isLight ? Colors.white : const Color(0xFF2563EB);

    return InkWell(
      onTap: () {
        l10n.toggleLanguage();
        onToggled?.call();
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 8 : 10,
          vertical: 5,
        ),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor, width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.language, size: 14, color: iconColor),
            const SizedBox(width: 4),
            Text(
              targetLabel,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                color: textColor,
                height: 1.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
