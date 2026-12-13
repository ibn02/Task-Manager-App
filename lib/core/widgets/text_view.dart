import 'package:flutter/material.dart';

class TextsView extends StatelessWidget {
  final String text;
  final FontWeight? fontWeight;
  final double fontSize;
  final Color fontColor;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;

  const TextsView({
    super.key,
    required this.text,
    required this.fontSize,
    required this.fontColor,
    this.fontWeight,
    this.textAlign,
    this.textDecoration,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: TextStyle(
        fontWeight: fontWeight,
        fontSize: fontSize,
        color: fontColor,
        fontFamily: "Inter",
        decoration: textDecoration
      ),
    );
  }
}
