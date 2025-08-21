import 'package:flutter/material.dart';
import 'package:woodshop/context.dart';
import 'package:woodshop/pages/shipping.dart';
import 'package:woodshop/style.dart';
import 'package:woodshop/widget/button.dart';
import 'package:woodshop/widget/custom.dart';

class MyBagPage extends StatefulWidget {
  const MyBagPage({super.key});

  @override
  State<MyBagPage> createState() => _MyBagPageState();
}

class _MyBagPageState extends State<MyBagPage> {
List items=[
  {
    'image':'assets/images/ep4.jpg',
    'str1':'Lexy coffee table',
    'str2':680.0,

  },
   {
    'image':'assets/images/c4.jpg',
    'str1':'Amos Chair',
    'str2':280.0,

  },
   {
    'image':'assets/images/ep4.jpg',
    'str1':'Lexy coffee table',
    'str2':1280.0,

  },
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgcolor,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: context.px(16)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              context.sbHeight(40),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Align(
                  alignment: Alignment.topRight,
                  child: Icon(Icons.close, color: Colors.black, size: 30),
                ),
              ),
              context.sbHeight(20),
              Text(
                'My Bag',
                style: heading(
                  context,
                ).copyWith(fontSize: context.sp(25), color: Colors.black),
              ),
              ...List.generate(items.length,(index)=>Column(
                children: [
                  context.sbHeight(15),
        
                  CustomCard(image: items[index]['image'], str1: items[index]['str1'], str2: items[index]['str2']),
                  context.sbHeight(15),
                  Divider(
                    thickness: 1,color: Colors.black26,
                  )
                ],
              )),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total Ammount',style: style1(context).copyWith(fontWeight: FontWeight.bold),),
                  Text('\$2240',style: subheading(context),),
                ],
              ),
                  context.sbHeight(50),
                  GestureDetector(
                    onTap: () {
                Navigator.push(context,
                MaterialPageRoute(builder: (context)=>ShippingPage()));
              },
                    child: CustomBt(name: 'Check out')),
                  context.sbHeight(25),
                  Center(child: Text('Continue shopping',style: style145(context).copyWith(fontWeight: FontWeight.w500),)),
        
                  context.sbHeight(60),
        
        
        
        
            ],
          ),
        ),
      ),
    );
  }
}
