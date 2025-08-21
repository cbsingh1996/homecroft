import 'package:flutter/material.dart';
import 'package:woodshop/context.dart';
import 'package:woodshop/pages/collections.dart';
import 'package:woodshop/pages/kewchair.dart';
import 'package:woodshop/pages/menu.dart';
import 'package:woodshop/pages/mybag.dart';
import 'package:woodshop/style.dart';

class FeaturePage extends StatefulWidget {
  const FeaturePage({super.key});

  @override
  State<FeaturePage> createState() => _FeaturePageState();
}

class _FeaturePageState extends State<FeaturePage> {
 final List px=[
    'assets/images/px1.jpg',
    'assets/images/c1.jpg',
    'assets/images/c2.jpg',
  ];
  final List ps=[
    'assets/images/ps1.jpg',
    'assets/images/ps2.jpg',
    'assets/images/ps3.jpg',
  ];
  int _currt = 0;
  List items = ['Featured', 'New', 'Collections'];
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
                            if(_currt==1)Navigator.push(context,MaterialPageRoute(builder: (context)=>KewChair()));
                            if(_currt==2)Navigator.push(context,MaterialPageRoute(builder: (context)=>CollectionsPage()));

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
                      if (index != items.length - 1) context.sbWidth(30),
                    ],
                  ),
                ),
              ),
            ),
            context.sbHeight(15),
            Padding(
                padding: EdgeInsets.symmetric(horizontal: context.px(16)),
              child: Material(
                color: Colors.white,
                elevation: 5,
                borderRadius: context.radius(12),
                child: Container(
                  padding: EdgeInsets.only(left: context.px(20)),
                  height: context.pxHeight(240),
                  width: double.infinity,
                  decoration: BoxDecoration(borderRadius: context.radius(12)),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'The Classic',
                              style: subheading(context, color: btcolor),
                            ),
                            context.sbHeight(15),
                            Text(
                              'Classic appearence\nwith a splash of color',
                              style: planetxt(context, color: Colors.black45),
                            ),
                            context.sbHeight(25),
                            Icon(
                              Icons.arrow_forward,
                              size: context.px(30),
                              color: Colors.black,
                              weight: 900,
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadiusGeometry.only(bottomRight: Radius.circular(context.px(12))),
                          child: Image.asset(
                            'assets/images/p11.png',
                            height: context.pxHeight(200),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            context.sbHeight(38),
            Padding(
                padding: EdgeInsets.symmetric(horizontal: context.px(16)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   Text('Best sellers',style: subheading(context),),
                   Text('View all',style: style145(context,color:btcolor ),)
                ],
              ),
            ),
            context.sbHeight(22),
            SizedBox(
              height: context.pxHeight(140),
              child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.only(left: context.px(16)),
                  children: List.generate(
                    px.length,
                    (index) => Row(
                      children: [
                          ClipRRect(
                                  borderRadius: context.radius(16),
                                  child: Image.asset(
                                    px[index],
                                    fit: BoxFit.cover,
                                    height: context.pxHeight(140),
                                    width: context.px(135),
                                  ),
                                ),
                        // if (index != items.length - 1) 
                        context.sbWidth(16),
                      ],
                    ),
                  ),
                ),
            ),
              context.sbHeight(26),
            Padding(
                padding: EdgeInsets.symmetric(horizontal: context.px(16)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   Text('Hand-picks',style: subheading(context),),
                   Text('View all',style: style145(context,color:btcolor ),)
                ],
              ),
            ),
            context.sbHeight(22),
            SizedBox(
              height: context.pxHeight(140),
              child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.only(left: context.px(16)),
                  children: List.generate(
                    ps.length,
                    (index) => Row(
                      children: [
                          ClipRRect(
                                  borderRadius: context.radius(16),
                                  child: Image.asset(
                                    ps[index],
                                    fit: BoxFit.cover,
                                    height: context.pxHeight(140),
                                    width: context.px(135),
                                  ),
                                ),
                        // if (index != items.length - 1) 
                        context.sbWidth(16),
                      ],
                    ),
                  ),
                ),
            ),
            context.sbHeight(30),

        
          ],
        ),
      ),
    );
  }
}
