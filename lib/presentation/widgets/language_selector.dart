/// Language selector with animated swap button.
///
/// Displays source and target language labels with flag emojis,
/// separated by a rotating swap icon that users tap to reverse
/// the translation direction.
library;

import 'package:flutter/material.dart';
import 'package:translations/core/constants/app_constants.dart';
import 'package:translations/core/theme/app_theme.dart';

/// A row showing [source → target] languages with a swap button.
class LanguageSelector extends StatefulWidget {
  /// Current source language code.
  final String sourceLanguage;

  /// Current target language code.
  final String targetLanguage;

  /// Called when the user taps the swap button.
  final VoidCallback onSwap;

  const LanguageSelector({
    super.key,
    required this.sourceLanguage,
    required this.targetLanguage,
    required this.onSwap,
  });

  @override
  State<LanguageSelector> createState() => _LanguageSelectorState();
}

class _LanguageSelectorState extends State<LanguageSelector>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _rotation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _rotation = Tween<double>(begin: 0, end: 0.5).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutCubic),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleSwap() {
    if (_controller.status == AnimationStatus.completed) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
    widget.onSwap();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // ── Source language chip ─────────────────────
        _LanguageChip(languageCode: widget.sourceLanguage),

        const SizedBox(width: 16),

        // ── Swap button ─────────────────────────────
        GestureDetector(
          onTap: _handleSwap,
          child: RotationTransition(
            turns: _rotation,
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: kAccentGradient,
                boxShadow: [
                  BoxShadow(
                    color: kPrimaryColor.withAlpha(80),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.swap_horiz_rounded,
                color: kBackgroundColor,
                size: 24,
              ),
            ),
          ),
        ),

        const SizedBox(width: 16),

        // ── Target language chip ────────────────────
        _LanguageChip(languageCode: widget.targetLanguage),
      ],
    );
  }
}

/// A compact chip showing a flag emoji and language name.
class _LanguageChip extends StatelessWidget {
  final String languageCode;

  const _LanguageChip({required this.languageCode});

  @override
  Widget build(BuildContext context) {
    final flag = kLanguageFlags[languageCode] ?? '';
    final name = kLanguageNames[languageCode] ?? languageCode;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: kGlassFillColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kGlassBorderColor, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(flag, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 8),
          Text(
            name,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}
