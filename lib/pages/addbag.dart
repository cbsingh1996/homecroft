import 'package:flutter/material.dart';
import 'package:woodshop/context.dart';
import 'package:woodshop/pages/mybag.dart';
import 'package:woodshop/style.dart';
import 'package:woodshop/widget/button.dart';

class AddBagPage extends StatefulWidget {
  const AddBagPage({super.key});

  @override
  State<AddBagPage> createState() => _AddBagPageState();
}

class _AddBagPageState extends State<AddBagPage> {
  int num = 1;
  int isselect = 0;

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
            // Icon(Icons.shopping_bag, color: Colors.black, size: context.px(30)),
            context.sbWidth(15),
            Padding(
              padding: EdgeInsets.only(right: context.px(16)),
              child: GestureDetector(
                onTap: () {},
                child: Icon(
                  Icons.menu,
                  color: Colors.black,
                  size: context.px(30),
                ),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          SizedBox(
            height: context.pxHeight(320),
            width: double.infinity,
            child: Align(
              alignment: Alignment.topCenter,
              child: Image.asset(
                'assets/images/ch.png',
                height: context.pxHeight(300),
                width: double.infinity,
              ),
            ),
          ),

          Expanded(
            child: Container(
              decoration: deco1(context, color: Colors.white),
              child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,

                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: context.px(16)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Kew Chairs', style: heading(context)),

                        context.sbHeight(4),
                        Text(
                          "A Modern Tradition",
                          style: style1(context, color: Colors.black26),
                        ),
                        context.sbHeight(25),
                        Text(
                          'Kew chair is contemperary shaker chair based on\nthe virtues of traditional craft.it carries on the folksy\nsimlicity and honesty of the archetypical chair',
                          style: planetxt(context, color: Colors.black26),
                        ),
                        context.sbHeight(30),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Size:",
                                  style: style145(
                                    context,
                                  ).copyWith(fontWeight: FontWeight.w700),
                                ),
                                context.sbHeight(8),
                                Text(
                                  "H:80cm W:50cm D:41cm",
                                  style: style145(
                                    context,
                                    color: Colors.black26,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Treatment:",
                                  style: style145(
                                    context,
                                  ).copyWith(fontWeight: FontWeight.w700),
                                ),
                                context.sbHeight(8),
                                Text(
                                  "Oak oiled, Weaved",
                                  style: style145(
                                    context,
                                    color: Colors.black26,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        context.sbHeight(25),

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
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      if (num > 1) num--;
                                    });
                                  },
                                  child: Material(
                                    color: Colors.white,
                                    elevation: 2,
                                    borderRadius: context.radius(18),
                                    child: CircleAvatar(
                                      radius: 18,
                                      backgroundColor: Colors.white,
                                      child: Center(
                                        child: Icon(
                                          Icons.remove,
                                          size: 28,
                                          color: Colors.black38,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                context.sbWidth(15),

                                Text("$num", style: subheading(context)),
                                context.sbWidth(15),

                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      num++;
                                    });
                                  },
                                  child: Material(
                                    color: Colors.white,
                                    elevation: 2,
                                    borderRadius: context.radius(18),
                                    child: CircleAvatar(
                                      radius: 18,
                                      backgroundColor: Colors.white,
                                      child: Center(
                                        child: Icon(
                                          Icons.add,
                                          size: 28,
                                          color: Colors.black38,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  context.sbHeight(30),
                  GestureDetector(
                    onTap: () {
              Navigator.push(context,
              MaterialPageRoute(builder: (context)=>MyBagPage()));
            },
                    child: CustomBt(name: 'Add to bag', height: context.pxHeight(70))),
                  

                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
