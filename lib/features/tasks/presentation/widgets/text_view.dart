import 'package:flutter/material.dart';

class TextsView extends StatelessWidget {
  final String text;
  final FontWeight? fontWeight;
  final double fontSize;
  final Color fontColor;

  const TextsView({
    super.key,
    required this.text,
    required this.fontSize,
    required this.fontColor,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: fontWeight,
        fontSize: fontSize,
        color: fontColor,
        fontFamily: "Inter",
      ),
    );
  }
}
