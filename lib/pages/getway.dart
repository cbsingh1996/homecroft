import 'package:flutter/material.dart';
import 'package:woodshop/context.dart';
import 'package:woodshop/style.dart';
import 'package:woodshop/widget/button.dart';

class AddCardPage extends StatefulWidget {
  const AddCardPage({super.key});

  @override
  State<AddCardPage> createState() => _AddCardPageState();
}

class _AddCardPageState extends State<AddCardPage> {
  String? selectedBank;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
       
        actions: [
          Padding(
            padding: EdgeInsets.only(right: context.px(16)),
            child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Align(
                  alignment: Alignment.topRight,
                  child: Icon(Icons.close, color: Colors.black, size: 30),
                ),
              ),
          ),
        ],
      ),
      body: SingleChildScrollView(
          padding: EdgeInsets.all(context.px(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Text(
              'Add Card',
              style: heading(
                context,
              ).copyWith(fontSize: context.sp(25), color: Colors.black),
            ),
            context.sbHeight(40),
                
            TextField(
              decoration: InputDecoration(
                hintText: "Account Name",
                hintStyle: TextStyle(fontSize: context.sp(16)),
                border: UnderlineInputBorder(),
              ),
            ),
            context.sbHeight(20),
                
            DropdownButtonFormField<String>(
              value: selectedBank,
              items: ["HDFC", "ICICI", "SBI", "Axis Bank"].map((bank) {
                return DropdownMenuItem(
                  value: bank,
                  child: Text(bank, style: TextStyle(fontSize: context.sp(16))),
                );
              }).toList(),
              onChanged: (value) {
                setState(() => selectedBank = value);
              },
              decoration: InputDecoration(
                hintText: "Bank",
                hintStyle: TextStyle(fontSize: context.sp(16)),
                border: UnderlineInputBorder(),
              ),
            ),
            context.sbHeight(20),
                
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Account Number",
                hintStyle: TextStyle(fontSize: context.sp(16)),
                border: UnderlineInputBorder(),
              ),
            ),
            context.sbHeight(20),
                
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Expire",
                      hintStyle: TextStyle(fontSize: context.sp(16)),
                      border: UnderlineInputBorder(),
                    ),
                  ),
                ),
                context.sbWidth(16),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Security Code",
                      hintStyle: TextStyle(fontSize: context.sp(16)),
                      border: UnderlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
                
            context.sbHeight(250),
                
            CustomBt(name: 'Add'),
            context.sbHeight(100),
          ],
        ),
      ),
    );
  }
}
