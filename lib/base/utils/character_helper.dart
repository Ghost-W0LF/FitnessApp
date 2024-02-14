import 'package:flutter/material.dart';

class CharacterHelper {
  /// Returns the number of characters that can fit in 3 lines
  static int getNumberOfCharactersFor3Lines(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double padding = 16.0; // Example padding
    double effectiveWidth = screenWidth - (padding * 2);

    double fontSize = 12.0;
    String sampleText =
        "abcdefghijklmnopqrstuvwxyz"; // Sample text for measurement

    // Create a TextPainter to measure text width
    final TextPainter textPainter = TextPainter(
      text: TextSpan(
        text: sampleText,
        style: TextStyle(fontSize: fontSize),
      ),
      textDirection: TextDirection.ltr,
    )..layout(minWidth: 0, maxWidth: double.infinity);

    // Measure the width of the sample text
    double textWidth = textPainter.width;

    // Calculate average character width
    double averageCharWidth = textWidth / sampleText.length;

    // Calculate characters per line and total for three lines
    int charsPerLine = (effectiveWidth / averageCharWidth).floor();
    int totalCharsForThreeLines = charsPerLine * 3;

    return totalCharsForThreeLines;
  }
}
