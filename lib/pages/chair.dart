import 'package:flutter/material.dart';
import 'package:woodshop/context.dart';
import 'package:woodshop/pages/kewchair.dart';
import 'package:woodshop/pages/menu.dart';
import 'package:woodshop/pages/mybag.dart';
import 'package:woodshop/style.dart';

class ChairPage extends StatefulWidget {
  const ChairPage({super.key});

  @override
  State<ChairPage> createState() => _ChairPageState();
}

class _ChairPageState extends State<ChairPage> {
  List chair1 = [
    {'name': 'Amos Chair', 'dis': '\$680', 'image': 'assets/images/c1.jpg'},
    {'name': 'Buro Chair', 'dis': '\$680', 'image': 'assets/images/c3.jpg'},
    {'name': 'Dram Chair', 'dis': '\$280', 'image': 'assets/images/c5.jpg'},
  ];
  List chair2 = [
    {'name': 'Kew Chair', 'dis': '\$580', 'image': 'assets/images/c2.jpg'},
    {'name': 'Tinar Chair', 'dis': '\$510', 'image': 'assets/images/c4.jpg'},
    {'name': 'Study Chair', 'dis': '\$340', 'image': 'assets/images/c6.jpg'},
  ];

  int _currt = 0;
  List items = ['Chair', 'Table', 'Sofa', 'Benches'];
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
            SizedBox(
              height: context.pxHeight(40),
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: context.px(16)),
                children: List.generate(
                  items.length,
                  (index) => Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _currt = index;
                          });
                        },
                        child: Text(
                          items[index],
                          style: heading(context).copyWith(
                            fontSize: context.sp(25),
                            color: _currt == index
                                ? Colors.black
                                : Colors.black26,
                          ),
                        ),
                      ),
                      if (index != items.length - 1) context.sbWidth(34),
                    ],
                  ),
                ),
              ),
            ),
            context.sbHeight(15),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: context.px(16)),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      children: List.generate(
                        chair1.length,
                        (index) => GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => KewChair(),
                              ),
                            );
                          },
                          child: Column(
                            children: [
                              Material(
                                color: Colors.white,
                                borderRadius: context.radius(12),
                                elevation: 6,
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: context.px(20),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      ClipRRect(
                                        borderRadius: context.radius(14),
                                        child: Image.asset(
                                          chair1[index]['image'],
                                          height: context.pxHeight(120),
                                          width: context.px(124),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      context.sbHeight(10),
                                      Text(
                                        chair1[index]['name'],
                                        style: subheading(context),
                                      ),
                                      context.sbHeight(8),
                                      Text(
                                        'A modern take on\nTradition',
                                        style: planetxt(
                                          context,
                                          color: Colors.black26,
                                        ),
                                      ),
                                      context.sbHeight(8),

                                      Row(
                                        children: [
                                          Text(
                                            chair1[index]['dis'],
                                            style: subheading(context).copyWith(
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ],
                                      ),
                                      context.sbHeight(20),
                                    ],
                                  ),
                                ),
                              ),
                              context.sbHeight(20),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  context.sbWidth(15),
                  Expanded(
                    child: Column(
                      children: List.generate(
                        chair2.length,
                        (index) => GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => KewChair(),
                              ),
                            );
                          },
                          child: Column(
                            children: [
                              Material(
                                color: Colors.white,
                                borderRadius: context.radius(12),
                                elevation: 6,
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: context.px(20),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      ClipRRect(
                                        borderRadius: context.radius(14),
                                        child: Image.asset(
                                          chair2[index]['image'],
                                          height: context.pxHeight(120),
                                          width: context.px(124),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      context.sbHeight(10),
                                      Text(
                                        chair2[index]['name'],
                                        style: subheading(context),
                                      ),
                                      context.sbHeight(8),
                                      Text(
                                        'A modern take on\nTradition',
                                        style: planetxt(
                                          context,
                                          color: Colors.black26,
                                        ),
                                      ),
                                      context.sbHeight(8),

                                      Row(
                                        children: [
                                          Text(
                                            chair2[index]['dis'],
                                            style: subheading(context).copyWith(
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ],
                                      ),
                                      context.sbHeight(20),
                                    ],
                                  ),
                                ),
                              ),
                              context.sbHeight(20),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
