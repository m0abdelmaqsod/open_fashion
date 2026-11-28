import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class Qty extends StatelessWidget {
  const Qty({super.key, required this.onTap, required this.svg});

  final onTap;
  final String svg;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(width: 0.5, color: Colors.grey),
        ),
        child: Padding(
          padding: const EdgeInsets.all(5),
          child: SvgPicture.asset(svg, color: Colors.black),
        ),
      ),
    );
  }
}
