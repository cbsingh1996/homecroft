import 'package:flutter/material.dart';
import 'package:woodshop/context.dart';
import 'package:woodshop/style.dart';
import 'package:woodshop/widget/button.dart';

class CongratsPage extends StatefulWidget {
  const CongratsPage({super.key});

  @override
  State<CongratsPage> createState() => _CongratsPageState();
}

class _CongratsPageState extends State<CongratsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgcolor,
      appBar: AppBar(
        backgroundColor: bgcolor,
        automaticallyImplyLeading: false,
        actions: [
          Padding(
            padding: EdgeInsets.all(context.px(16)),
            child: Icon(Icons.menu, color: Colors.black, size: context.px(30)),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(context.px(16)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Image.asset(
              'assets/images/ic2.png',
              height: context.pxHeight(90),
              width: context.px(90),
              fit: BoxFit.contain,
            ),
            Text('Congrats!', style: subheading(context)),
            Text(
              'thanku for your purchesing. Your order',
              style: style1(context),
              maxLines: 2,
            ),
            Text(
              'will be shipped in 2-4 working days',
              style: style1(context),
              maxLines: 2,
            ),
            context.sbHeight(190),
            GestureDetector(
              onTap: () {
              
                Navigator.pop(context);
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const CustomBt(name: 'Start shopping'),
            ),
            context.sbHeight(100),
          ],
        ),
      ),
    );
  }
}
