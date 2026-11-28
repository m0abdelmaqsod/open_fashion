import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.label,
    required this.controller,
  });

  final String label;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTapOutside: (v) => FocusManager.instance.primaryFocus?.unfocus(),
      
      validator: (v) {
        if (v == null || v.isEmpty) {
          return "please Fill The field";
        }
        // if (v.length < 8) {
        //   return "Password Must Be 8 Numbers";
        // }
        return null;
      },

      controller: controller,
      decoration: InputDecoration(
        border: UnderlineInputBorder(),
        hintText: label,
        hintStyle: TextStyle(
          color: Color(0xff979797),
          fontSize: 18,
          fontFamily: "TenorSans",
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.black),
        ),
      ),
    );
  }
}
