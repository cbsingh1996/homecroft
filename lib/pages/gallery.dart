import 'package:flutter/material.dart';
import 'package:woodshop/context.dart';
import 'package:woodshop/pages/chair.dart';
import 'package:woodshop/pages/menu.dart';
import 'package:woodshop/pages/mybag.dart';
import 'package:woodshop/style.dart';
import 'package:woodshop/widget/custom.dart';

class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key});

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  final List categories = [
    {
      "title": "Chairs",
      "subtitle": "Beautifully resolved furniture",
      "action": "View all Chairs",
      "image": "assets/images/ps1.jpg",
    },
    {
      "title": "Tables",
      "subtitle": "Perfect for every room",
      "action": "View all Tables",
      "image": "assets/images/c2.jpg",
    },
    {
      "title": "Sofas",
      "subtitle": "Comfort with style",
      "action": "View all Sofas",
      "image": "assets/images/c3.jpg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: bgcolor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
       
        actions: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MyBagPage()),
              );
            },
            child: Icon(
              Icons.shopping_bag,
              color: Colors.black,
              size: context.px(26),
            ),
          ),
          context.sbWidth(15),

          Padding(
            padding: EdgeInsets.only(right: context.px(16)),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MenuPage()),
                );
              },
              child: Icon(
                Icons.menu,
                color: Colors.black,
                size: context.px(26),
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          Image.asset(
            'assets/images/gl.jpg',
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Positioned(
            top: context.pxHeight(110),
            left: context.px(16),
            child: Text(
              'Gallery',
              style: heading(
                context,
              ).copyWith(fontSize: context.sp(28), color: Colors.black),
            ),
          ),

          Positioned(
            bottom: context.pxHeight(80),
            left: context.px(20),
            child: SizedBox(
              height: context.pxHeight(150),
              width: context.screenWidth,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  GestureDetector(
                    onTap: () {
                       Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ChairPage()),
                );
                    },
                    child: CategoryCard(
                      title: categories[0]['title'],
                      subtitle: categories[0]['subtitle'],
                      actionText: categories[0]['action'],
                      imagePath: categories[0]['image'],
                    ),
                  ),
                  context.sbWidth(15),
                  GestureDetector(
                     onTap: () {
                       Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ChairPage()),
                );
                    },
                    child: CategoryCard(
                      title: categories[1]['title'],
                      subtitle: categories[1]['subtitle'],
                      actionText: categories[1]['action'],
                      imagePath: categories[1]['image'],
                    ),
                  ),
                  context.sbWidth(15),
                  GestureDetector(
                     onTap: () {
                       Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ChairPage()),
                );
                    },
                    child: CategoryCard(
                      title: categories[2]['title'],
                      subtitle: categories[2]['subtitle'],
                      actionText: categories[2]['action'],
                      imagePath: categories[2]['image'],
                    ),
                  ),
                  context.sbWidth(50),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
