import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion22/components/custom_text.dart';
import 'package:open_fashion22/models/cover_model.dart';

class SliderLikes extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 380,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: CoverModel.cover.length,
        itemBuilder: (context, index) {
          final item = CoverModel.cover[index];
          return Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(item.image, height: 320, fit: BoxFit.cover),
                Gap(20),

                CustomText(
                  text: item.title.toUpperCase(),
                  align: TextAlign.start,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
