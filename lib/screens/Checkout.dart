import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion22/components/cart_widget.dart';
import 'package:open_fashion22/components/custom_appbar.dart';
import 'package:open_fashion22/components/custom_button.dart';
import 'package:open_fashion22/components/custom_text.dart';
import 'package:open_fashion22/components/text_header.dart';
import 'package:open_fashion22/screens/PlaceOrder.dart';

class Checkout extends StatefulWidget {
  const Checkout({
    super.key,
    required this.image,
    required this.title,
    required this.desc,
    required this.price,
  });
  final String image;
  final String title;
  final String desc;
  final int price;

  @override
  State<Checkout> createState() => _CheckoutState();
}

class _CheckoutState extends State<Checkout> {
  int selectedQty = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppbar(
        isBlackk: false,
        svg: "assets/images/svg/Backward.svg",
        onTap: () {
          Navigator.pop(context);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            Gap(20),

            TextHeader(text: "Checkout"),

            Gap(10),
            Image.asset(
              "assets/images/line.png",
              width: 150,
              color: Colors.black,
            ),

            Gap(30),

            CartWidget(
              image: widget.image,
              title: widget.title,
              desc: widget.desc,
              price: widget.price,
              qty: selectedQty,
              onChanged: (v) {
                setState(() {
                  selectedQty = v;
                });
              },
            ),

            Gap(25),

            Container(height: 0.5, color: Colors.grey),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
              child: Row(
                children: [
                  SvgPicture.asset(
                    "assets/images/svg/Vector (1).svg",
                    color: Colors.black,
                  ),
                  Gap(20),
                  CustomText(text: "Add promo code", color: Colors.black),
                ],
              ),
            ),

            Container(height: 0.5, color: Colors.grey),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
                        "assets/images/svg/Vector (2).svg",
                        color: Colors.black,
                      ),

                      Gap(20),
                      CustomText(
                        text: "Delivery",
                        color: Colors.black,
                        size: 18,
                      ),
                    ],
                  ),
                  CustomText(text: "Free", color: Colors.black),
                ],
              ),
            ),
            Container(height: 0.5, color: Colors.grey),
            Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  text: "Est. Total".toUpperCase(),
                  color: Colors.black,
                  size: 18,
                ),
                CustomText(
                  text: "\$ ${widget.price * selectedQty}",
                  size: 20,
                  color: Color(0xffDD8560),
                ),
              ],
            ),

            Gap(25),

            CustomButton(
              text: "Checkout",

              isSvgg: true,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (c) {
                      return PlaceOrder(
                        image: widget.image,
                        name: widget.title,
                        desc: widget.desc,
                        qty: selectedQty,
                        price: widget.price,
                        Total: widget.price * selectedQty,
                      );
                    },
                  ),
                );
              },
            ),

            Gap(15),
          ],
        ),
      ),
    );
  }
}
