import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

class CustomText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final double? letterSpacing;
  final double? height;

  const CustomText(
    this.text, {
    super.key,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.letterSpacing,
    this.height,
  });

  const CustomText.headingLarge(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : fontSize = 28,
       fontWeight = FontWeight.bold,
       letterSpacing = null,
       height = null;

  const CustomText.headingMedium(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : fontSize = 22,
       fontWeight = FontWeight.w600,
       letterSpacing = null,
       height = null;

  const CustomText.title(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : fontSize = 18,
       fontWeight = FontWeight.w600,
       letterSpacing = null,
       height = null;

  const CustomText.subtitle(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : fontSize = 14,
       fontWeight = FontWeight.w500,
       letterSpacing = null,
       height = null;

  const CustomText.body(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : fontSize = 14,
       fontWeight = FontWeight.normal,
       letterSpacing = null,
       height = null;

  const CustomText.caption(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : fontSize = 12,
       fontWeight = FontWeight.normal,
       letterSpacing = null,
       height = null;

  const CustomText.price(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : fontSize = 16,
       fontWeight = FontWeight.bold,
       letterSpacing = null,
       height = null;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style: GoogleFonts.sora(
        fontSize: fontSize ?? 14,
        fontWeight: fontWeight ?? FontWeight.normal,
        color: color ?? AppColors.textPrimary,
        letterSpacing: letterSpacing,
        height: height,
      ),
    );
  }
}
