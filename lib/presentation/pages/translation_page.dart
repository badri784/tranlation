/// Main translation page — assembles all widgets into the full UI.
///
/// Responsive layout:
/// - Mobile / narrow: vertically stacked cards
/// - Wide (tablet / web): side-by-side cards
///
/// Connects to [TranslationCubit] via BlocBuilder for reactive updates.
library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:translations/core/constants/app_constants.dart';
import 'package:translations/core/theme/app_theme.dart';
import 'package:translations/presentation/cubit/translation_cubit.dart';
import 'package:translations/presentation/cubit/translation_state.dart';
import 'package:translations/presentation/widgets/language_selector.dart';
import 'package:translations/presentation/widgets/translation_input_card.dart';
import 'package:translations/presentation/widgets/translation_output_card.dart';

/// The primary screen of the translation app.
class TranslationPage extends StatefulWidget {
  const TranslationPage({super.key});

  @override
  State<TranslationPage> createState() => _TranslationPageState();
}

class _TranslationPageState extends State<TranslationPage> {
  final _inputController = TextEditingController();

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(
          // Subtle gradient mesh background
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              kBackgroundColor,
              Color(0xFF0F1535),
              kBackgroundColor,
            ],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: SafeArea(
          child: BlocConsumer<TranslationCubit, TranslationState>(
            // Show snackbar on error
            listener: (context, state) {
              if (state.errorMessage != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.errorMessage!),
                    backgroundColor: kErrorColor,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                );
              }
            },
            listenWhen: (prev, curr) =>
                prev.errorMessage != curr.errorMessage &&
                curr.errorMessage != null,
            builder: (context, state) {
              return LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth > 720;
                  return _buildBody(context, state, isWide);
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    TranslationState state,
    bool isWide,
  ) {
    final cubit = context.read<TranslationCubit>();

    // Sync controller with cubit state (e.g., after swap)
    if (_inputController.text != state.inputText) {
      _inputController.text = state.inputText;
      _inputController.selection = TextSelection.fromPosition(
        TextPosition(offset: state.inputText.length),
      );
    }

    return CustomScrollView(
      slivers: [
        // ── App Bar ───────────────────────────────────
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
            child: Row(
              children: [
                // Gradient accent bar
                Container(
                  width: 4,
                  height: 32,
                  decoration: BoxDecoration(
                    gradient: kAccentGradient,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  'Translator',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                const Spacer(),
                // Subtle branding
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: kGlassFillColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: kGlassBorderColor, width: 1),
                  ),
                  child: Text(
                    'EN ↔ AR',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: kPrimaryColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // ── Language Selector ─────────────────────────
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: LanguageSelector(
              sourceLanguage: state.sourceLanguage,
              targetLanguage: state.targetLanguage,
              onSwap: cubit.swapLanguages,
            ),
          ),
        ),

        // ── Translation Cards ─────────────────────────
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: isWide
                ? _buildWideLayout(context, state, cubit)
                : _buildNarrowLayout(context, state, cubit),
          ),
        ),

        // ── Translate Button ──────────────────────────
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: _TranslateButton(
              isLoading: state.isLoading,
              isEnabled: state.inputText.trim().isNotEmpty &&
                  state.inputText.length <= kMaxCharacterLimit,
              onPressed: cubit.translate,
            ),
          ),
        ),

        // Bottom spacing
        const SliverToBoxAdapter(
          child: SizedBox(height: 40),
        ),
      ],
    );
  }

  /// Narrow layout: input card stacked above output card.
  Widget _buildNarrowLayout(
    BuildContext context,
    TranslationState state,
    TranslationCubit cubit,
  ) {
    return Column(
      children: [
        TranslationInputCard(
          sourceLanguage: state.sourceLanguage,
          controller: _inputController,
          onChanged: cubit.updateInput,
          onClear: () {
            _inputController.clear();
            cubit.clearAll();
          },
        ),
        const SizedBox(height: 16),
        TranslationOutputCard(
          targetLanguage: state.targetLanguage,
          translatedText: state.translatedText,
          isLoading: state.isLoading,
        ),
      ],
    );
  }

  /// Wide layout: input and output cards side by side.
  Widget _buildWideLayout(
    BuildContext context,
    TranslationState state,
    TranslationCubit cubit,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: TranslationInputCard(
            sourceLanguage: state.sourceLanguage,
            controller: _inputController,
            onChanged: cubit.updateInput,
            onClear: () {
              _inputController.clear();
              cubit.clearAll();
            },
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: TranslationOutputCard(
            targetLanguage: state.targetLanguage,
            translatedText: state.translatedText,
            isLoading: state.isLoading,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────
//  Translate Button
// ─────────────────────────────────────────────────────────

/// Gradient translate button with loading state.
class _TranslateButton extends StatelessWidget {
  final bool isLoading;
  final bool isEnabled;
  final VoidCallback onPressed;

  const _TranslateButton({
    required this.isLoading,
    required this.isEnabled,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: isEnabled && !isLoading ? onPressed : null,
            borderRadius: BorderRadius.circular(16),
            child: Ink(
              decoration: BoxDecoration(
                gradient: isEnabled ? kAccentGradient : null,
                color: isEnabled ? null : kMutedTextColor.withAlpha(40),
                borderRadius: BorderRadius.circular(16),
                boxShadow: isEnabled
                    ? [
                        BoxShadow(
                          color: kPrimaryColor.withAlpha(60),
                          blurRadius: 20,
                          offset: const Offset(0, 6),
                        ),
                      ]
                    : null,
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 48,
                  vertical: 16,
                ),
                child: isLoading
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(kBackgroundColor),
                        ),
                      )
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.translate_rounded,
                            color: isEnabled
                                ? kBackgroundColor
                                : kMutedTextColor,
                            size: 20,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            'Translate',
                            style: TextStyle(
                              color: isEnabled
                                  ? kBackgroundColor
                                  : kMutedTextColor,
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
