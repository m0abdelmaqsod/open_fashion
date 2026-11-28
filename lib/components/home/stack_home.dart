import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class StackHome extends StatelessWidget {
  const StackHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: 10,
          left: 0,
          right: 0,
          child: SvgPicture.asset(
            "assets/images/svg/10.svg",
            fit: BoxFit.scaleDown,
          ),
        ),
        Positioned(
          top: 40,
          left: 0,
          right: 0,
          child: SvgPicture.asset(
            "assets/images/svg/October.svg",
            fit: BoxFit.scaleDown,
          ),
        ),
        Positioned(
          top: 85,
          left: 0,
          right: 0,
          child: SvgPicture.asset(
            "assets/images/svg/Collection.svg",
            fit: BoxFit.scaleDown,
          ),
        ),
      ],
    );
  }
}
