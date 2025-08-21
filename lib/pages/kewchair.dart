import 'package:flutter/material.dart';
import 'package:woodshop/context.dart';
import 'package:woodshop/pages/addbag.dart';
import 'package:woodshop/pages/menu.dart';
import 'package:woodshop/pages/mybag.dart';
import 'package:woodshop/style.dart';

class KewChair extends StatefulWidget {
  const KewChair({super.key});

  @override
  State<KewChair> createState() => _KewChairState();
}

class _KewChairState extends State<KewChair> {
  int isselect = 0;
  final List images = [
    'assets/images/lol.jpg',
    'assets/images/ps1.jpg',
    'assets/images/c2.jpg',
    'assets/images/c4.jpg',
  ];
  List color = [btcolor, Colors.brown, Colors.black];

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
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: context.px(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Kew Chairs',
                    style: heading(
                      context,
                    ).copyWith(fontSize: context.sp(25), color: Colors.black),
                  ),
                  SizedBox(
                    height: context.pxHeight(300),
                    width: double.infinity,
                    child: Image.asset(
                      'assets/images/ch.png',
                      fit: BoxFit.cover,
                    ),
                  ),

                  context.sbHeight(10),
                  Text("A Modern Tradition", style: subheading(context)),
                  context.sbHeight(8),
                  Text(
                    'Kew chair is contemperary shaker chair based on\nthe virtues of traditional craft.it carries on the folksy\nsimlicity and honesty of the archetypical chair',
                    style: planetxt(context, color: Colors.black26),
                  ),
                  context.sbHeight(30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: List.generate(
                          color.length,
                          (index) => Row(
                            children: [
                              CircleAvatar(
                                radius: isselect == index ? 18 : 11,
                                backgroundColor: Colors.white,
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      isselect = index;
                                    });
                                  },
                                  child: CircleAvatar(
                                    radius: 12,
                                    backgroundColor: color[index],
                                  ),
                                ),
                              ),
                              context.sbWidth(25),
                            ],
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AddBagPage(),
                            ),
                          );
                        },
                        child: CircleAvatar(
                          radius: 30,
                          backgroundColor: btcolor,
                          child: Center(
                            child: Icon(
                              Icons.shopping_bag,
                              color: Colors.white,
                              size: 30,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  context.sbHeight(30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'You may also like',
                        style: style145(
                          context,
                        ).copyWith(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        'View all',
                        style: style1(
                          context,
                        ).copyWith(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  context.sbHeight(10),
                ],
              ),
            ),
            SizedBox(
              height: context.pxHeight(100),
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.only(left: context.px(16)),

                children: List.generate(
                  images.length,
                  (index) => Row(
                    children: [
                      ClipRRect(
                        borderRadius: context.radius(16),
                        child: Image.asset(
                          images[index],
                          fit: BoxFit.cover,
                          height: context.pxHeight(100),
                          width: context.px(100),
                        ),
                      ),
                      context.sbWidth(16),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
