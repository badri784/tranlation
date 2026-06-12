/// Input card for the source text.
///
/// Features:
/// - Multi-line text field with RTL support for Arabic
/// - Live character counter that changes color near the limit
/// - Clear button to reset input
/// - Glassmorphism styling via [GlassCard]
library;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:translations/core/constants/app_constants.dart';
import 'package:translations/core/theme/app_theme.dart';
import 'package:translations/core/utils/language_utils.dart';
import 'package:translations/presentation/widgets/glass_card.dart';

/// Text input area with character counter and clear button.
class TranslationInputCard extends StatelessWidget {
  /// Current source language code (used for RTL detection).
  final String sourceLanguage;

  /// Controller for the text field.
  final TextEditingController controller;

  /// Called on every text change.
  final ValueChanged<String> onChanged;

  /// Called when the clear button is tapped.
  final VoidCallback onClear;

  const TranslationInputCard({
    super.key,
    required this.sourceLanguage,
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final charCount = controller.text.length;
    final isNearLimit = charCount > kMaxCharacterLimit * 0.85;
    final isOverLimit = charCount > kMaxCharacterLimit;
    final isRtl = isRtlLanguage(sourceLanguage);

    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header row ──────────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                kLanguageNames[sourceLanguage] ?? sourceLanguage,
                style: Theme.of(context).textTheme.labelLarge,
              ),
              if (controller.text.isNotEmpty)
                GestureDetector(
                  onTap: onClear,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: kGlassFillColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.close_rounded,
                      size: 18,
                      color: kMutedTextColor,
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 12),

          // ── Text field ──────────────────────────────
          TextField(
            controller: controller,
            onChanged: onChanged,
            maxLines: 6,
            minLines: 4,
            maxLength: kMaxCharacterLimit,
            textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
            style: _inputTextStyle(isRtl),
            buildCounter: (
              context, {
              required currentLength,
              required isFocused,
              required maxLength,
            }) =>
                null, // We render our own counter below
            decoration: InputDecoration(
              hintText: isRtl ? 'اكتب النص هنا...' : 'Enter text here...',
              hintTextDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
          ),

          const SizedBox(height: 8),

          // ── Character counter ───────────────────────
          Align(
            alignment: Alignment.centerRight,
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: isOverLimit
                        ? kErrorColor
                        : isNearLimit
                            ? kWarningColor
                            : kMutedTextColor,
                    fontWeight:
                        isOverLimit ? FontWeight.w700 : FontWeight.w400,
                  ),
              child: Text('$charCount / $kMaxCharacterLimit'),
            ),
          ),
        ],
      ),
    );
  }

  /// Returns the appropriate text style, using Cairo for Arabic.
  TextStyle _inputTextStyle(bool isRtl) {
    final baseStyle = const TextStyle(
      fontSize: 16,
      color: Colors.white,
      height: 1.6,
    );

    return isRtl
        ? GoogleFonts.cairo(textStyle: baseStyle)
        : GoogleFonts.inter(textStyle: baseStyle);
  }
}
