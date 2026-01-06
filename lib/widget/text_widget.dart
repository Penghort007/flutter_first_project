import 'package:flutter/material.dart';

class TextWidget extends StatelessWidget {
  const TextWidget(
    this.text, {
    super.key,
    this.textAlign,
    this.overflow,
    this.maxLines,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.backgroundColor,
    this.height,
    this.fontStyle,
    this.decoration,
  });

  final String text;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final int? maxLines;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? backgroundColor;
  final double? height;
  final FontStyle? fontStyle;
  final TextDecoration? decoration;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textScaler: TextScaler.noScaling,
      textAlign: textAlign,
      overflow: overflow,
      maxLines: maxLines,

      style: TextStyle(
        fontFamily: 'english',
        fontFamilyFallback: const ['khmer'],
        color: color,
        backgroundColor: backgroundColor,
        fontSize: fontSize,
        fontWeight: fontWeight,
        height: height,
        fontStyle: fontStyle,
        decoration: decoration,
      ),
    );
  }
}
