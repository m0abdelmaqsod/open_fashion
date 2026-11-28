import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion22/components/cart_widget.dart';
import 'package:open_fashion22/components/custom_appbar.dart';
import 'package:open_fashion22/components/custom_button.dart';
import 'package:open_fashion22/components/custom_container.dart';
import 'package:open_fashion22/components/custom_text.dart';
import 'package:open_fashion22/components/payment_success.dart';
import 'package:open_fashion22/components/text_header.dart';
import 'package:open_fashion22/screens/AddCard.dart';
import 'package:open_fashion22/screens/Add_adress.dart';

class PlaceOrder extends StatefulWidget {
  const PlaceOrder({
    super.key,
    required this.image,
    required this.name,
    required this.desc,
    required this.qty,
    required this.Total,
    required this.price,
  });

  final String image;
  final String name;
  final String desc;
  final int qty;
  final int price;
  final int Total;

  @override
  State<PlaceOrder> createState() => _PlaceOrderState();
}

class _PlaceOrderState extends State<PlaceOrder> {
  dynamic _savedAddress;
  dynamic _savedCard;
  late int selectedQty;

  @override
  void initState() {
    selectedQty = widget.qty;
    super.initState();
  }

  // address
  void _openAddress(context) async {
    final adressData = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddAdress()),
    );

    if (adressData != null) {
      setState(() {
        _savedAddress = adressData;
      });
    }
  }

  // card
  void _openCard() async {
    final cardData = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => Addcard()),
    );

    if (cardData != null) {
      setState(() {
        _savedCard = cardData;
      });
    }
  }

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
            Gap(10),
            TextHeader(text: "Checkout"),

            Gap(10),
            Image.asset(
              "assets/images/line.png",
              width: 150,
              color: Colors.black,
            ),

            Gap(20),

            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CustomText(
                  text: "Shipping adress".toUpperCase(),
                  color: Colors.black,
                ),

                Gap(5),
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: _savedAddress != null
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            CustomText(
                              text:
                                  "${_savedAddress['first']} ${_savedAddress['last']}",
                              color: Colors.black,
                              size: 20,
                              weight: FontWeight.w600,
                            ),
                            Gap(5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(
                                      text: "${_savedAddress['adress']}",
                                      color: Colors.black,
                                    ),
                                    CustomText(
                                      text: "${_savedAddress['city']}",
                                      color: Colors.black,
                                    ),
                                    CustomText(
                                      text: "${_savedAddress['phone']}",
                                      color: Colors.black,
                                    ),
                                  ],
                                ),
                                Icon(
                                  Icons.arrow_forward_ios_outlined,
                                  size: 18,
                                  color: Color(0xff000000),
                                ),
                              ],
                            ),
                          ],
                        )
                      : SizedBox.shrink(),
                ),
              ],
            ),
            Gap(15),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _savedAddress == null
                    ? GestureDetector(
                        onTap: () {
                          _openAddress(context);
                        },
                        child: CustomContainer(
                          text: "Add shipping adress",
                          icon: Icon(Icons.add),
                          isFreee: false,
                        ),
                      )
                    : SizedBox.shrink(),

                Gap(30),

                CustomText(
                  text: "Payment Method".toUpperCase(),
                  color: Colors.black,
                ),

                Gap(10),

                // =======
                // card
                _savedCard == null
                    ? GestureDetector(
                        onTap: () => _openCard(),

                        child: CustomContainer(
                          text: "select payment method",
                          icon: Icon(Icons.keyboard_arrow_down_outlined),
                          isFreee: false,
                        ),
                      )
                    : Column(
                        children: [
                          Container(height: 0.5, color: Colors.grey),
                          Gap(30),
                          Row(
                            children: [
                              SvgPicture.asset(
                                "assets/images/card/MasterCard.svg",
                              ),
                              Gap(10),
                              CustomText(
                                text: "Master Card Ending",
                                color: Colors.black,
                                size: 18,
                              ),
                              Gap(10),
                              CustomText(
                                text:
                                    "••••${_savedCard['number'].toString().substring(_savedCard['number'].length - 2)}",
                                color: Colors.black,
                                size: 18,
                              ),
                              Spacer(),
                              Icon(
                                Icons.arrow_forward_ios_outlined,
                                size: 18,
                                color: Color(0xff000000),
                              ),
                            ],
                          ),
                          Gap(30),
                          Container(height: 0.5, color: Colors.grey),
                        ],
                      ),
                Gap(30),

                CustomText(
                  text: "Shipping Method".toUpperCase(),
                  color: Colors.black,
                ),

                Gap(10),

                CartWidget(
                  image: widget.image,
                  title: widget.name,
                  desc: widget.desc,
                  price: widget.price,
                  qty: widget.qty,
                  onChanged: (qty) {
                    setState(() {
                      selectedQty = qty;
                    });
                  },
                ),
              ],
            ),

            Spacer(),

            // =========
            // Total
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  text: "Total".toUpperCase(),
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
              color: _savedCard != null && _savedAddress != null
                  ? Colors.black
                  : Colors.grey,
              text: "Place order",
              isSvgg: true,
              onTap: () {
                if (_savedCard != null && _savedAddress != null) {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return Dialog(
                        backgroundColor: Colors.white,
                        insetPadding: EdgeInsets.symmetric(horizontal: 15),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: PaymentSuccess(),
                        ),
                      );
                    },
                  );
                }
              },
            ),
            Gap(15),
          ],
        ),
      ),
    );
  }
}
