import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
// import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion22/components/custom_appbar.dart';
import 'package:open_fashion22/components/custom_button.dart';
import 'package:open_fashion22/components/text_header.dart';

class Addcard extends StatefulWidget {
  const Addcard({super.key});

  @override
  State<Addcard> createState() => _AddcardState();
}

class _AddcardState extends State<Addcard> {
  String cardNumber = '';

  String expiryDate = '';

  String cardHolderName = '';

  String cvvCode = '';

  bool isShow = false;

  final _key = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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

          TextHeader(text: "Payment method"),

          Gap(10),

          Image.asset(
            "assets/images/line.png",
            width: 150,
            color: Colors.black,
          ),

          Gap(20),

          CreditCardWidget(
            cardNumber: cardNumber,
            expiryDate: expiryDate,
            cardHolderName: cardHolderName.toUpperCase(),
            cvvCode: cvvCode,
            showBackView: isShow,
            onCreditCardWidgetChange: (v) {},
            cardBgColor: Colors.black,
            // isChipVisible: true,

            isHolderNameVisible: true,
          ),

          CreditCardForm(
            formKey: _key,
            cardNumber: cardNumber,
            expiryDate: expiryDate,
            cardHolderName: cardHolderName.toUpperCase(),
            cvvCode: cvvCode,
            onCreditCardModelChange: onCreditCardChange,
            themeColor: Colors.black,
          ),

          Spacer(),

          CustomButton(
            text: "ADD CARD",
            isSvgg: false,
            onTap: () {
              if (_key.currentState!.validate()) {
                final data = {
                  'number': cardNumber,
                  'date': expiryDate,
                  'name': cardHolderName,
                  'cvv': cvvCode,
                };
                Navigator.pop(context, data);
              }
            },
          ),

          Gap(15),
        ],
      ),
    );
  }

  void onCreditCardChange(CreditCardModel data) {
    setState(() {
      cardNumber = data.cardNumber;
      cardHolderName = data.cardHolderName;
      cvvCode = data.cvvCode;
      expiryDate = data.expiryDate;
      isShow = data.isCvvFocused;
    });
  }
}
