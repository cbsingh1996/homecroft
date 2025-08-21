import 'package:flutter/material.dart';
import 'package:woodshop/context.dart';
import 'package:woodshop/pages/payment.dart';
import 'package:woodshop/style.dart';
import 'package:woodshop/widget/button.dart';

class ShippingPage extends StatefulWidget {
  const ShippingPage({super.key});

  @override
  State<ShippingPage> createState() => _ShippingPageState();
}

class _ShippingPageState extends State<ShippingPage> {
  String? method;
  String? countory;
  String? city;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgcolor,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: bgcolor,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(
            Icons.arrow_back,
            color: Colors.black,
            size: context.px(30),
          ),
        ),
        actions: [
          context.sbWidth(15),
          Padding(
            padding: EdgeInsets.only(right: context.px(16)),
            child: Icon(Icons.menu, color: Colors.black, size: context.px(30)),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          physics: BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: context.px(16)),
          children: [
            Text(
              'Shipping',
              style: heading(context).copyWith(
                fontSize: context.sp(25),
                color: Colors.black,
              ),
            ),
            context.sbHeight(50),
            TextField(
              style: planetxt(context),
              textAlignVertical: TextAlignVertical.center,
              decoration: InputDecoration(
                hintText: 'Full Name',
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: btcolor, width: 2),
                ),
                hintStyle: subheading(context),
              ),
            ),
            context.sbHeight(30),
            TextField(
              style: planetxt(context),
              textAlignVertical: TextAlignVertical.center,
              decoration: InputDecoration(
                hintText: 'Address',
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: btcolor, width: 2),
                ),
                hintStyle: subheading(context),
              ),
            ),
            context.sbHeight(30),
            Row(
              children: [
                Expanded(
                  child: DropdownButton<String>(
                    value: city,
                    hint: Text("Select City", style: subheading(context)),
                    isExpanded: true,
                    items: [
                      DropdownMenuItem(value: "Bhopal", child: Text("Bhopal")),
                      DropdownMenuItem(value: "Indore", child: Text("Indore")),
                      DropdownMenuItem(value: "Delhi", child: Text("Delhi")),
                    ],
                    onChanged: (newValue) {
                      setState(() {
                        city = newValue!;
                      });
                    },
                  ),
                ),
                context.sbWidth(10),
                Expanded(
                  child: TextField(
                    style: planetxt(context),
                    textAlignVertical: TextAlignVertical.center,
                    decoration: InputDecoration(
                      hintText: 'Pin Code',
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: btcolor, width: 2),
                      ),
                      hintStyle: subheading(context),
                    ),
                  ),
                ),
              ],
            ),
            context.sbHeight(30),
            DropdownButton<String>(
              value: countory,
              hint: Text("Country", style: subheading(context)),
              isExpanded: true,
              items: [
                DropdownMenuItem(value: "in", child: Text("India")),
                DropdownMenuItem(value: "As", child: Text("Australia")),
                DropdownMenuItem(value: "Ch", child: Text("China")),
              ],
              onChanged: (newValue) {
                setState(() {
                  countory = newValue!;
                });
              },
            ),
            context.sbHeight(30),
            DropdownButton<String>(
              value: method,
              hint: Text("Shipping Method", style: subheading(context)),
              isExpanded: true,
              items: [
                DropdownMenuItem(value: "SM", child: Text("Standard Method")),
                DropdownMenuItem(value: 'VM', child: Text("Via Bus")),
                DropdownMenuItem(value: 'VT', child: Text("Via Trains")),
              ],
              onChanged: (newValue) {
                setState(() {
                  method = newValue!;
                });
              },
            ),
            context.sbHeight(150),
            GestureDetector(
            onTap: () {
              Navigator.push(context,
              MaterialPageRoute(builder: (context)=>PaymentPage()));
            },
              child:  CustomBt(name: 'Continue to Payment')),
            context.sbHeight(100),
          ],
        ),
      ),
    );
  }
}
