import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  String text;
  TextStyle style;
  int maxLines;
  CustomText({super.key, required this.text, required this.style, this.maxLines = 1});

  @override
  Widget build(BuildContext context) {
    return  Text(
      text,
      style: style,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.center,
    );
  }
}
