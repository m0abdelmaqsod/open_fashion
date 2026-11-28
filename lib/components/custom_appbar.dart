import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion22/components/core/colors.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppbar({
    super.key,
    required this.isBlackk,
    required this.svg,
    this.onTap,
  });
  final bool isBlackk;
  final String svg;
  final onTap;

  @override
  Size get preferredSize => Size.fromHeight(80);

  @override
  Widget build(BuildContext context) {
    bool isBlack = isBlackk;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: AppBar(
        backgroundColor: isBlack ? AppColors.primary : Colors.white,
        leading: GestureDetector(
          onTap: onTap,
          child: SvgPicture.asset(
            svg,
            color: isBlack ? Colors.white : AppColors.primary,
          ),
        ),
        leadingWidth: 30,

        title: SvgPicture.asset(
          "assets/images/svg/Logo.svg",
          color: isBlack ? Colors.white : AppColors.primary,
        ),
        centerTitle: true,

        actions: [
          SvgPicture.asset(
            "assets/images/svg/Search.svg",
            width: 28,
            color: isBlack ? Colors.white : AppColors.primary,
          ),
          Gap(20),
          SvgPicture.asset(
            "assets/images/svg/shopping bag.svg",
            width: 28,
            color: isBlack ? Colors.white : AppColors.primary,
          ),
        ],
      ),
    );
  }
}
