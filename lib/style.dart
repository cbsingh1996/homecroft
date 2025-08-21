import 'package:flutter/material.dart';
import 'package:woodshop/context.dart';

 Color btcolor=const Color(0xFFFDD079);
 Color bgcolor=const Color(0xFFF5F5F5);



 BoxDecoration deco1(BuildContext context,{required Color color})=>BoxDecoration(
  color:color ,
  borderRadius: context.radius(30)
 );

TextStyle heading(BuildContext context,{Color?color})=>TextStyle(
  overflow:TextOverflow.ellipsis,
  fontSize: context.sp(20),
  fontWeight: FontWeight.bold,
  color: color??Colors.black
);

TextStyle subheading(BuildContext context,{Color?color})=>TextStyle(
  overflow:TextOverflow.ellipsis,
  fontSize: context.sp(16),
  fontWeight: FontWeight.w600,
  color: color??Colors.black
);

TextStyle style145(BuildContext context,{Color?color})=>TextStyle(
  overflow:TextOverflow.ellipsis,
  fontSize: context.sp(14),
  fontWeight: FontWeight.w500,
  color: color??Colors.black
);

TextStyle planetxt(BuildContext context,{Color?color})=>TextStyle(
  overflow:TextOverflow.ellipsis,
  fontSize: context.sp(12),
  fontWeight: FontWeight.w400,
  color: color??Colors.black
);

TextStyle style1(BuildContext context,{Color?color})=>TextStyle(
  overflow:TextOverflow.ellipsis,
  fontSize: context.sp(12),
  fontWeight: FontWeight.w400,
  color: color??Colors.black54
);
