import 'package:flutter/material.dart';
import 'package:woodshop/context.dart';
import 'package:woodshop/pages/feature.dart';
import 'package:woodshop/pages/menu.dart';
import 'package:woodshop/pages/mybag.dart';
import 'package:woodshop/style.dart';
import 'package:woodshop/widget/custom.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {

  final List product1 = [
    {
      'height': 150.0,
      'image': 'assets/images/ep1.jpg',
      'name': 'Pome Bench',
      'price': '\$2,380',
    },
    {
      'height': 110.0,
      'image': 'assets/images/ep2.jpg',
      'name': 'Hony Sofa chair',
      'price': '\$2,380',
    },
    {
      'height': 110.0,
      'image': 'assets/images/ep3.jpg',
      'name': 'Rest Chair',
      'price': '\$2,380',
    },
  ];
  final List product2 = [
  {
    'height': 220.0,
    'image': 'assets/images/ep4.jpg',
    'name': 'Lexy Coffy Table',
    'price': '\$680',
  },
  {
    'height': 220.0,
    'image': 'assets/images/ep5.jpg',
    'name': 'Round Table',
    'price': '\$1,280',
  },
];  final List products = [
    {
      'image': 'assets/images/ep1.jpg',
      'name': 'Pome Bench',
      'price': '\$2,380',
    },
    {
      'image': 'assets/images/ep2.jpg',
      'name': 'Hony Sofa chair',
      'price': '\$2,380',
    },
    {
      'image': 'assets/images/ep3.jpg',
      'name': 'Rest Chair',
      'price': '\$2,380',
    },
 
  {
    'image': 'assets/images/ep4.jpg',
    'name': 'Lexy Coffy Table',
    'price': '\$680',
  },
  {
    'image': 'assets/images/ep5.jpg',
    'name': 'Round Table',
    'price': '\$1,280',
  },
];
  final List<String> pr = ['120 Products', 'Popular'];
  int _currt = 0;
  int iscurrt = 0;
  int istrue = 0;

  final List<String> items = [
    'assets/images/ic.png',
    'assets/images/ic2.png',
    'assets/images/ic3.png',
    'assets/images/ic31.png',
  ];

  final List<String> str = ['Living Room', 'chair', 'bathtub', 'Lamp'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgcolor,
      appBar: AppBar(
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
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: context.px(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            context.sbHeight(10),
            Text('Explore', style: heading(context)),
            context.sbHeight(20),
            SizedBox(
              height: context.pxHeight(110),
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: List.generate(
                  items.length,
                  (index) => GestureDetector(
                    onTap: () {
                      setState(() {
                        _currt = index;
                      });
                    },
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        if (index == _currt)
                          CircleAvatar(
                            radius: context.px(55),
                            backgroundColor: Colors.white,
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    height: context.pxHeight(45),
                                    width: context.px(45),
                                    child: Image.asset(
                                      items[index],
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  Text(
                                    str[index],
                                    style: planetxt(
                                      context,
                                    ).copyWith(color: Colors.black38),
                                  ),
                                ],
                              ),
                            ),
                          )
                        else
                          SizedBox(
                            height: context.pxHeight(65),
                            width: context.px(65),
                            child: Image.asset(items[index], fit: BoxFit.cover),
                          ),
                        if (index != items.length - 1) context.sbWidth(20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            context.sbHeight(25),
            Row(
              children: [
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(pr.length, (index) {
                      return GestureDetector(
                        onTap: () {
                          if(pr[index]=='Popular'){
                            Navigator.push(context, 
                            MaterialPageRoute(builder: (context)=>FeaturePage()));
                          }
                         
                        },
                        child: Text(
                          pr[index],
                          style: style145(context).copyWith(
                            color: istrue == index
                                ? Colors.black
                                : Colors.black26,
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down,
                  color:  Colors.black26,
                  size: context.px(26),
                ),
                context.sbWidth(10),
                Row(
                  children: [
                    GestureDetector(
                       onTap: () {
                        setState(() {
                          iscurrt=0;
                        });
                      },
                      child: SizedBox(
                        height: context.pxHeight(26),
                        width: context.px(26),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  height: context.pxHeight(12),
                                  width: context.px(12),
                                  decoration: BoxDecoration(
                                    color: iscurrt == 0
                                        ? Colors.black
                                        : Colors.black26,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                                context.sbWidth(2),
                                Container(
                                  height: context.pxHeight(12),
                                  width: context.px(12),
                                  decoration: BoxDecoration(
                                    color: iscurrt == 0
                                        ? Colors.black
                                        : Colors.black26,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                              ],
                            ),
                            context.sbHeight(2),
                            Row(
                              children: [
                                Container(
                                  height: context.pxHeight(12),
                                  width: context.px(12),
                                  decoration: BoxDecoration(
                                    color: iscurrt == 0
                                        ? Colors.black
                                        : Colors.black26,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                                context.sbWidth(2),
                                Container(
                                  height: context.pxHeight(12),
                                  width: context.px(12),
                                  decoration: BoxDecoration(
                                    color: iscurrt == 0
                                        ? Colors.black
                                        : Colors.black26,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    context.sbWidth(10),
                    GestureDetector(

                      onTap: () {
                        setState(() {
                          iscurrt=1;
                        });
                      },
                      child: Container(
                        height: context.pxHeight(26),
                        width: context.px(26),
                        decoration: BoxDecoration(
                          color: iscurrt == 1 ? Colors.black : Colors.black26,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            context.sbHeight(10),
            if (iscurrt == 0) ...{
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: context.px(164),
                    child: Column(
                      children: List.generate(
                        product1.length,
                        (index) => CustomProduct(
                          height: product1[index]['height'],
                          image: product1[index]['image'],
                          name: product1[index]['name'],
                          price: product1[index]['price'],
                        ),
                      ),
                    ),
                  ),
                  context.sbWidth(15),
                  SizedBox(
                    width: context.px(164),
                    child: Column(
                      children: List.generate(
                        product2.length,
                        (index) => CustomProduct(
                          height: product2[index]['height'],
                          image: product2[index]['image'],
                          name: product2[index]['name'],
                          price: product2[index]['price'],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            } else ...{
              Column(
                children: List.generate(
                  products.length,
                  (index) => Column(
                    children: [
                      Material(
                        color: Colors.white,
                        elevation: 5,
                        borderRadius: context.radius(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: context.radius(16),
                              child: Image.asset(
                                products[index]['image'],
                                fit: BoxFit.cover,
                                height: context.pxHeight(343),
                                width: double.infinity,
                              ),
                            ),
                            context.sbHeight(10),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: context.px(20)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    products[index]['name'],
                                    style: style1(context),
                                  ),
                                  Icon(
                                    Icons.arrow_forward,
                                    size: context.px(30),
                                    color: Colors.black,
                                    weight: 900,
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: context.px(20)),
                              child: Text(
                                products[index]['price'],
                                style: planetxt(context),
                              ),
                            ),
                            context.sbHeight(10),
                          ],
                        ),
                      ),
                       context.sbHeight(20)
                    ],
                  ),
                ),
              ),
            },

            if(iscurrt==0) context.sbHeight(20),
          ],
        ),
      ),
    );
  }
}
