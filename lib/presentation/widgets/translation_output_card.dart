/// Output card for the translated text.
///
/// Features:
/// - Animated fade-in when translation arrives
/// - Copy-to-clipboard button
/// - RTL support for Arabic output
/// - Shimmer loading placeholder
/// - Glassmorphism styling via [GlassCard]
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:translations/core/constants/app_constants.dart';
import 'package:translations/core/theme/app_theme.dart';
import 'package:translations/core/utils/language_utils.dart';
import 'package:translations/presentation/widgets/glass_card.dart';

/// Displays the translated text with copy and loading states.
class TranslationOutputCard extends StatelessWidget {
  /// Current target language code.
  final String targetLanguage;

  /// The translated text to display.
  final String translatedText;

  /// Whether a translation is currently loading.
  final bool isLoading;

  const TranslationOutputCard({
    super.key,
    required this.targetLanguage,
    required this.translatedText,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    final isRtl = isRtlLanguage(targetLanguage);

    return GlassCard(
      padding: const EdgeInsets.all(16),
      borderColor: translatedText.isNotEmpty
          ? kPrimaryColor.withAlpha(60)
          : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header row ──────────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                kLanguageNames[targetLanguage] ?? targetLanguage,
                style: Theme.of(context).textTheme.labelLarge,
              ),
              if (translatedText.isNotEmpty)
                GestureDetector(
                  onTap: () => _copyToClipboard(context),
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: kPrimaryColor.withAlpha(30),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.copy_rounded,
                      size: 18,
                      color: kPrimaryColor,
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 12),

          // ── Content area ────────────────────────────
          if (isLoading)
            _buildLoadingShimmer()
          else if (translatedText.isEmpty)
            _buildPlaceholder(context, isRtl)
          else
            _buildTranslatedText(isRtl),
        ],
      ),
    );
  }

  /// Animated shimmer lines to indicate loading.
  Widget _buildLoadingShimmer() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(
        3,
        (index) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: _ShimmerLine(
            width: index == 2 ? 0.6 : (index == 1 ? 0.85 : 1.0),
          ),
        ),
      ),
    );
  }

  /// Placeholder text shown before any translation.
  Widget _buildPlaceholder(BuildContext context, bool isRtl) {
    return SizedBox(
      height: 80,
      child: Center(
        child: Text(
          isRtl ? 'ستظهر الترجمة هنا' : 'Translation will appear here',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: kMutedTextColor.withAlpha(100),
              ),
          textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
        ),
      ),
    );
  }

  /// The actual translated text with fade-in animation.
  Widget _buildTranslatedText(bool isRtl) {
    final style = isRtl
        ? GoogleFonts.cairo(
            fontSize: 16,
            color: Colors.white,
            height: 1.6,
          )
        : GoogleFonts.inter(
            fontSize: 16,
            color: Colors.white,
            height: 1.6,
          );

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: SelectableText(
        translatedText,
        key: ValueKey(translatedText),
        textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
        style: style,
      ),
    );
  }

  /// Copies translated text to clipboard and shows a snackbar.
  void _copyToClipboard(BuildContext context) {
    Clipboard.setData(ClipboardData(text: translatedText));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Copied to clipboard!'),
        backgroundColor: kPrimaryColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────
//  Shimmer Loading Line
// ─────────────────────────────────────────────────────────

/// A single animated shimmer line used in the loading state.
class _ShimmerLine extends StatefulWidget {
  /// Fraction of the parent width (0.0 – 1.0).
  final double width;

  const _ShimmerLine({required this.width});

  @override
  State<_ShimmerLine> createState() => _ShimmerLineState();
}

class _ShimmerLineState extends State<_ShimmerLine>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);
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
      builder: (context, child) {
        return FractionallySizedBox(
          alignment: Alignment.centerLeft,
          widthFactor: widget.width,
          child: Container(
            height: 14,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(7),
              color: kMutedTextColor.withAlpha(
                (30 + 30 * _controller.value).toInt(),
              ),
            ),
          ),
        );
      },
    );
  }
}

