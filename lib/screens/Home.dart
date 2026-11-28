import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion22/components/core/colors.dart';
import 'package:open_fashion22/components/custom_appbar.dart';
import 'package:open_fashion22/components/custom_text.dart';
import 'package:open_fashion22/components/home/product.dart';
import 'package:open_fashion22/components/home/slider_likes.dart';
import 'package:open_fashion22/components/home/stack_home.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppbar(isBlackk: true, svg: "assets/images/svg/Menu.svg"),
      body: ListView(
        children: [
          SizedBox(height: 130, child: Stack(children: [StackHome()])),

          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  Image.asset("assets/images/image 20.png"),

                  Gap(30),

                  Product(),

                  Gap(10),

                  CustomText(text: "You may also like".toUpperCase(), size: 28),

                  Gap(10),

                  Image.asset("assets/images/line.png", width: 200),

                  Gap(30),

                  SliderLikes(),

                  Gap(50),
                  Container(
                    color: Colors.white,
                    child: Column(
                      children: [
                        Gap(40),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            SvgPicture.asset(
                              "assets/images/social/Vector (1).svg",
                            ),
                            // Gap(20),
                            Image.asset("assets/images/social/Vector.png"),
                            Image.asset("assets/images/social/Vector (1).png"),
                          ],
                        ),

                        Gap(20),

                        Image.asset(
                          "assets/images/line.png",
                          width: 180,
                          color: Colors.black,
                        ),

                        Gap(20),

                        Column(
                          children: [
                            CustomText(
                              text: "support@openui.design",
                              size: 18,
                              color: Colors.black,
                              weight: FontWeight.bold,
                            ),
                            Gap(10),
                            CustomText(
                              text: "+60 825 876",
                              size: 18,
                              color: Colors.black,
                              weight: FontWeight.bold,
                            ),
                            Gap(10),
                            CustomText(
                              text: "08:00 - 22:00 - Everyday",
                              size: 18,
                              color: Colors.black,
                              weight: FontWeight.bold,
                            ),
                          ],
                        ),

                        Gap(20),

                        Image.asset(
                          "assets/images/line.png",
                          width: 180,
                          color: Colors.black,
                        ),

                        Gap(20),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                          children: [
                            CustomText(
                              text: "About",
                              color: Colors.black,
                              size: 18,
                              weight: FontWeight.bold,
                            ),
                            CustomText(
                              text: "Contact",
                              color: Colors.black,
                              size: 18,
                              weight: FontWeight.bold,
                            ),
                            CustomText(
                              text: "Blog",
                              color: Colors.black,
                              size: 18,
                              weight: FontWeight.bold,
                            ),
                          ],
                        ),

                        Gap(20),

                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 30),
                          width: double.infinity,
                          color: Color(0xFFF0F0F0),
                          child: CustomText(
                            text: "Copyright© OpenUI All Rights Reserved.",
                            color: Colors.black,
                            align: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
