import 'package:flutter/material.dart';
import 'package:woodshop/context.dart';
import 'package:woodshop/pages/onboarding.dart';
import 'package:woodshop/style.dart';

class Homecroft extends StatefulWidget {
  const Homecroft({super.key});

  @override
  State<Homecroft> createState() => _HomecroftState();
}

class _HomecroftState extends State<Homecroft> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgcolor,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: context.pxHeight(90),
              width: context.px(90),
              decoration: deco1(context, color: btcolor),
              child: Image.asset(
                'assets/images/ic1.png',
                height: context.pxHeight(40),
                width: context.px(40),
              ),
            ),
            context.sbHeight(10),
            Text('HomeCroft', style: subheading(context)),
          ],
        ),
      ),
    );
  }
}
