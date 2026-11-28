import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion22/components/custom_appbar.dart';
import 'package:open_fashion22/components/custom_button.dart';
import 'package:open_fashion22/components/custom_text.dart';
import 'package:open_fashion22/components/custom_text_field.dart';

class AddAdress extends StatefulWidget {
  const AddAdress({super.key});

  @override
  State<AddAdress> createState() => _AddAdressState();
}

class _AddAdressState extends State<AddAdress> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final adressController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final zipCodeController = TextEditingController();
  final phoneController = TextEditingController();
  // GlobalKey
  final _formKey = GlobalKey<FormState>();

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
      body: Column(
        children: [
          Gap(10),

          CustomText(
            text: "Add shipping adress".toUpperCase(),
            color: Colors.black,
            size: 22,
          ),

          Gap(10),

          Image.asset(
            "assets/images/line.png",
            width: 150,
            color: Colors.black,
          ),

          Gap(20),

          Form(
            key: _formKey,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          label: "First Name",
                          controller: firstNameController,
                        ),
                      ),
                      Gap(20),
                      Expanded(
                        child: CustomTextField(
                          label: "Last Name",
                          controller: lastNameController,
                        ),
                      ),
                    ],
                  ),

                  Gap(20),

                  CustomTextField(
                    label: "Adress",
                    controller: adressController,
                  ),

                  Gap(20),

                  CustomTextField(label: "City", controller: cityController),

                  Gap(20),
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          label: "State",
                          controller: stateController,
                        ),
                      ),
                      Gap(20),
                      Expanded(
                        child: CustomTextField(
                          label: "ZIP Code",
                          controller: zipCodeController,
                        ),
                      ),
                    ],
                  ),

                  Gap(20),

                  CustomTextField(
                    label: "Phone Number",
                    controller: phoneController,
                  ),
                ],
              ),
            ),
          ),

          Spacer(),

          CustomButton(
            text: "ADD NoW",
            isSvgg: false,
            onTap: () {
              if (_formKey.currentState!.validate()) {
                final data = {
                  'first': firstNameController.text,
                  'last': lastNameController.text,
                  'adress': adressController.text,
                  'city': cityController.text,
                  'phone': phoneController.text,
                };
                Navigator.pop(context, data);
                return print(data);
              } else {
                return print("no");
              }
            },
          ),

          Gap(15),
        ],
      ),
    );
  }
}
