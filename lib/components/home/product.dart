import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion22/components/custom_text.dart';
import 'package:open_fashion22/models/Product_modal.dart';
import 'package:open_fashion22/screens/Checkout.dart';

class Product extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: ProductModal.product.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 15,
        mainAxisSpacing: 0,
        childAspectRatio: 0.53,
      ),
      itemBuilder: (context, index) {
        final item = ProductModal.product[index];
        return GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Checkout(
                image: item.image,
                title: item.name,
                desc: item.description,
                price: item.price,
              ),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(item.image, height: 250, fit: BoxFit.cover),
              Gap(10),
              CustomText(text: item.name),
              CustomText(
                text: item.description,
                color: Color(0xFF757575),
                size: 14,
              ),
              CustomText(text: "\$ ${item.price}", color: Color(0xffDD8560)),
            ],
          ),
        );
      },
    );
  }
}
