import 'package:flutter/material.dart';
import 'package:open_fashion22/components/custom_text.dart';

class TextHeader extends StatelessWidget {
  const TextHeader({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return CustomText(
      text: text.toUpperCase(),
      align: TextAlign.center,
      size: 20,
      color: Colors.black,
      spacing: 8,
      weight: FontWeight.w600,
    );
  }
}
