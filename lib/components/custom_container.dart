import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion22/components/custom_text.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({
    super.key,
    required this.text,
    required this.icon,
    required this.isFreee,
  });

  final String text;
  final Icon icon;
  final bool isFreee;

  @override
  Widget build(BuildContext context) {
  final bool isFree = isFreee;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(50)),
        color: Color(0xffF9F9F9),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(text: text, color: Colors.black, size: 18),
            Row(
              children: [
                isFree
                    ? CustomText(text: "FREE", color: Colors.black)
                    : SizedBox.shrink(),
                Gap(20),
                Icon(icon.icon),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
