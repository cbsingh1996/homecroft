import 'package:flutter/material.dart';
import 'package:woodshop/context.dart';
import 'package:woodshop/pages/congrats.dart';
import 'package:woodshop/style.dart';
import 'package:woodshop/widget/button.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgcolor,
      appBar: AppBar(
        backgroundColor: bgcolor,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(
            Icons.arrow_back,
            color: Colors.black,
            size: context.px(30),
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: context.px(16)),
            child: Icon(Icons.menu, color: Colors.black, size: context.px(30)),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          
          padding: EdgeInsets.symmetric(horizontal: context.px(16)),
          children: [
            Text(
              "Payment",
              style: heading(
                context,
              ).copyWith(fontSize: context.sp(25), color: Colors.black),
            ),
            context.sbHeight(30),

            Container(
              height: context.pxHeight(200),
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.grey.shade300,
                image: DecorationImage(
                  image: AssetImage(
                    "assets/card.png",
                  ), 
                  fit: BoxFit.cover,
                ),
              ),
            ),

            context.sbHeight(20),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "Add new card",
                  style: planetxt(
                    context,
                    color: Colors.black38,
                  ).copyWith(fontWeight: FontWeight.w500),
                ),
                SizedBox(width: 8),

                Material(
                  elevation: 2,
                  shape: CircleBorder(),
                  child: CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.add, color: Colors.grey, size: 22),
                  ),
                ),
              ],
            ),

            context.sbHeight(180),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total Amount",
                  style: planetxt(
                    context,
                    color: Colors.black38,
                  ).copyWith(fontWeight: FontWeight.bold),
                ),
                Text(
                  "\$2,180",
                  style: heading(context).copyWith(
                    fontSize: context.sp(20),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            context.sbHeight(50),
             GestureDetector(
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CongratsPage(),
                  ),
                );
              },
              child: const CustomBt(name: "Confirm"),
            ),


            context.sbHeight(100),
          ],
        ),
      ),
    );
  }
}
