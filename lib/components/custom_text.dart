import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    this.color = Colors.white,
    this.size = 16,
    this.weight = FontWeight.normal,
    this.max = 1,
    this.align = TextAlign.start,
    this.spacing = 1,
  });

  final String text;
  final Color color;
  final double size;
  final FontWeight weight;
  final int max;
  final TextAlign align;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: max,
      textAlign: align,
      style: TextStyle(
        color: color,
        fontSize: size,
        fontWeight: weight,
        letterSpacing: spacing,
        fontFamily: "TenorSans",
      ),
    );
  }
}
