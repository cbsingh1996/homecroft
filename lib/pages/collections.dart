import 'package:flutter/material.dart';
import 'package:woodshop/context.dart';
import 'package:woodshop/pages/chair.dart';
import 'package:woodshop/pages/menu.dart';
import 'package:woodshop/pages/mybag.dart';
import 'package:woodshop/style.dart';

class CollectionsPage extends StatefulWidget {
  const CollectionsPage({super.key});

  @override
  State<CollectionsPage> createState() => _CollectionsPageState();
}

class _CollectionsPageState extends State<CollectionsPage> {
  final List images = [
    'assets/images/img1.jpg',
    'assets/images/img2.jpg',
    'assets/images/tb2.jpg',
  ];
  List str = [
    {
      'name': 'Modern Dining',
      'dis': 'Classic yet contemporary\nwith a timeless quality',
    },
    {
      'name': 'Zen Living',
      'dis': 'Classic yet contemporary\nwith a timeless quality',
    },
    {
      'name': 'Modern Dining',
      'dis': 'Classic yet contemporary\nwith a timeless quality',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgcolor,
      appBar: PreferredSize(
        preferredSize: Size(double.infinity, context.pxHeight(56)),
        child: AppBar(
          backgroundColor: bgcolor,
          actions: [
            GestureDetector(
            onTap: () {
              Navigator.push(context,
              MaterialPageRoute(builder: (context)=>MyBagPage()));
            },
            child: Icon(Icons.shopping_bag, color: Colors.black, size: context.px(30))),
          context.sbWidth(15),
          Padding(
            padding: EdgeInsets.only(right: context.px(16)),
            child: GestureDetector(
               onTap: () {
              Navigator.push(context,
              MaterialPageRoute(builder: (context)=>MenuPage()));
            },
              child: Icon(Icons.menu, color: Colors.black, size: context.px(30))),
          ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: context.px(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Collections',
              style: heading(
                context,
              ).copyWith(fontSize: context.sp(25), color: Colors.black),
            ),
            context.sbHeight(15),
            Column(
              children: List.generate(
                images.length,
                (index) => Column(
                  children: [
                    Stack(
                      children: [
                        SizedBox(
                          height: context.pxHeight(235),
                          width: double.infinity,
                          child: ClipRRect(
                            borderRadius: context.radius(14),
                            child: Image.asset(
                              images[index],
                              height: context.pxHeight(235),
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          left: context.px(20),
                          bottom: context.pxHeight(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                str[index]['name'],
                                style: subheading(context, color: Colors.white),
                              ),
                              context.sbHeight(4),
                              Text(
                                str[index]['dis'],
                                style: planetxt(context, color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          right: context.px(20),
                          bottom: context.pxHeight(20),
                          child: Icon(
                            Icons.arrow_forward_rounded,
                            size: context.px(20),
                            color: Colors.white,
                            weight: 900,
                          ),
                        ),
                      ],
                    ),
                    context.sbHeight(26),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
