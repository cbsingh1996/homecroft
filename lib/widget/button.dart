import 'package:flutter/material.dart';
import 'package:woodshop/context.dart';
import 'package:woodshop/style.dart';

class CustomBt extends StatelessWidget {
  final Color color;
  final String name;
  final double height;
  const CustomBt({
    super.key,
    required this.name,
    this.color = const Color(0xFFFDD079), 
    this.height = 60,      
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: context.radius(30),
      elevation: 8,
      child: Container(
        height: height,
        width: double.infinity,
        decoration: deco1(context,color:color ),
        child: Center(child: Text(name,style: style145(context),))
      ),
    );
  }
}