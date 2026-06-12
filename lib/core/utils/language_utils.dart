/// Language utility functions.
///
/// Provides helpers for detecting the primary language of a text
/// based on Unicode character ranges.
library;

/// Returns `true` if the majority of alphabetic characters in [text]
/// fall within the Arabic Unicode block (U+0600 – U+06FF).
///
/// This is a simple heuristic — it counts Arabic vs. Latin characters
/// and returns `true` when Arabic characters are the majority.
bool isArabicText(String text) {
  if (text.trim().isEmpty) return false;

  int arabicCount = 0;
  int latinCount = 0;

  for (final codeUnit in text.runes) {
    if (codeUnit >= 0x0600 && codeUnit <= 0x06FF) {
      arabicCount++;
    } else if ((codeUnit >= 0x0041 && codeUnit <= 0x005A) ||
        (codeUnit >= 0x0061 && codeUnit <= 0x007A)) {
      latinCount++;
    }
  }

  return arabicCount > latinCount;
}

/// Returns the appropriate [TextDirection] string for a given language code.
///
/// Arabic (`ar`) uses right-to-left; everything else defaults to left-to-right.
bool isRtlLanguage(String languageCode) => languageCode == 'ar';
