import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion22/components/custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    required this.isSvgg,
    this.onTap,
    this.color = Colors.black,
    this.textColor = Colors.white,
    this.border = 0,
    this.borderColor = Colors.transparent,
  });

  final String text;
  final bool isSvgg;
  final Color color;
  final Color textColor;
  final Color borderColor;
  final double border;
  final onTap;

  @override
  Widget build(BuildContext context) {
    bool isSvg = isSvgg;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(width: border, color: borderColor),
          color: color,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              isSvg
                  ? Row(
                      children: [
                        SvgPicture.asset(
                          "assets/images/svg/shopping bag.svg",
                          width: 23,
                        ),
                        Gap(20),
                      ],
                    )
                  : SizedBox.shrink(),

              CustomText(
                text: text.toUpperCase(),
                size: 18,
                spacing: 1,
                color: textColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
