import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion22/components/custom_text.dart';
import 'package:open_fashion22/components/qty.dart';

class CartWidget extends StatefulWidget {
  const CartWidget({
    super.key,
    required this.image,
    required this.title,
    required this.desc,
    required this.price,
    required this.onChanged,
    required this.qty,
  });
  final String image;
  final String title;
  final String desc;
  final int price;
  final int qty;

  final Function(int) onChanged;

  @override
  State<CartWidget> createState() => _CartWidgetState();
}

class _CartWidgetState extends State<CartWidget> {
  // final String price;
  late int number;

  @override
  void initState() {
    number = 1;
    number = widget.qty;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(widget.image, fit: BoxFit.cover, height: 130),
        Gap(10),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: widget.title.toUpperCase(),
              spacing: 3,
              weight: FontWeight.bold,
              color: Colors.black,
            ),
            Gap(5),
            CustomText(text: widget.desc, color: Colors.black, size: 15),
            Gap(10),

            // QTY
            Row(
              children: [
                Qty(
                  onTap: () {
                    setState(() {
                      if (number > 1) {
                        number--;
                        widget.onChanged(number);
                      }
                    });
                  },
                  svg: "assets/images/p/Plus (1).svg",
                ),

                Gap(10),

                CustomText(
                  text: number.toString(),
                  color: Colors.black,
                  weight: FontWeight.bold,
                ),
                Gap(10),

                Qty(
                  onTap: () {
                    setState(() {
                      if (number < 10) {
                        number++;
                        widget.onChanged(number);
                      }
                    });
                  },
                  svg: "assets/images/p/Plus.svg",
                ),
              ],
            ),

            Gap(10),
            CustomText(
              text: "\$ ${widget.price}",
              color: Color(0xffDD8560),
              size: 20,
            ),
          ],
        ),
      ],
    );
  }
}
