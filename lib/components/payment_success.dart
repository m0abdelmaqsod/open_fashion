import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion22/components/custom_button.dart';
import 'package:open_fashion22/components/custom_text.dart';

class PaymentSuccess extends StatelessWidget {
  const PaymentSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: double.infinity,
      height: 520,
      child: Column(
        children: [
          Gap(15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Align(
                alignment: Alignment.centerRight,
                child: Icon(CupertinoIcons.clear),
              ),
            ),
          ),
          Gap(5),
          CustomText(
            text: "Payment Success".toUpperCase(),
            spacing: 5,
            size: 18,
            weight: FontWeight.w600,
            color: Colors.black,
          ),

          Gap(30),

          SvgPicture.asset("assets/images/status/Vector.svg", width: 80),

          Gap(30),

          CustomText(
            text: "Your Payment was success",
            size: 18,
            weight: FontWeight.w600,
            color: Colors.black,
          ),
          Gap(10),
          CustomText(
            text: "Payment ID 15263541",
            size: 16,
            color: Colors.black,
          ),

          Gap(20),
          Image.asset(
            "assets/images/line.png",
            width: 150,
            color: Colors.black,
          ),

          Gap(20),

          CustomText(
            text: "Rate your purchase",
            weight: FontWeight.w600,
            color: Colors.black,
          ),

          Gap(20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                "assets/images/svg/Vector (3).svg",
                // width: 40,
              ),

              Gap(20),

              Image.asset("assets/images/status/Happy.png"),

              Gap(20),

              Image.asset("assets/images/status/In Love.png"),
            ],
          ),

          Gap(40),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomButton(
                text: "SUBMIT",
                isSvgg: false,
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
              ),
              Gap(10),
              CustomButton(
                text: "BACK TO HOME",
                color: Colors.white,
                border: 0.5,
                borderColor: Colors.black,
                textColor: Colors.black,
                isSvgg: false,
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
