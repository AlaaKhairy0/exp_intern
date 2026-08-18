import 'dart:developer';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/cupertino.dart';

import '../components/Text/custom_text.dart';
import '../components/text/custom_auto_size_text.dart';
import '../utility/app_theme.dart';

class GetRialSpan {
  final String inputText;

  GetRialSpan({required this.inputText});
  List<TextSpan> spans = [];
  List<String> parts = [];
  List<int> splitPositions = [];

  _splitCases() {
    final splitWords = ["ريال", "rial", "r.s", "SAR", ".رس","ر.س"];
    for (var word in splitWords) {
      if (inputText.contains(word)) {
        parts = inputText.split(word);
        break;
      }
    }
  }

  // List<int> _getSplitPositions(String splitWord) {
  //   final positions = <int>[];
  //   final words = inputText.split(splitWord);
  //   log('words: $words');
  //   for (int i = 0; i < words.length; i++) {
  //     if (words[i].contains(splitWord)) {
  //       positions.add(i);
  //     }
  //   }
  //   log(positions.toString());
  //
  //   return positions;
  // }

  Widget buildStyledText({required TextStyle? style, int? maxLines}) {
    _splitCases();
    for (int i = 0; i < parts.length; i++) {
      if (parts[i].isNotEmpty && i == parts.length - 1) {
        spans.add(TextSpan(
          text: parts[i],
          style: style,
        ));
      } else if (parts[i].isNotEmpty && i != parts.length - 1) {
        spans.add(TextSpan(
          text: parts[i],
          style: style,
        ));
        spans.add(TextSpan(
            text: "SAR", style: style!.copyWith(fontFamily: AppFonts.sarFont, fontSize: style.fontSize! + 4.0)));
      }
    }
    if (parts.isEmpty) {
      return CustomText(
        text: inputText,
        fontSize: style!.fontSize!,
        color: style.color!,
        maxLines: maxLines ?? 2,
        fontFamily: style.fontFamily,
      );
    }
    return AutoSizeText.rich(
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      TextSpan(children: spans),
    );
  }
}
