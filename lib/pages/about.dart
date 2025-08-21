import 'package:flutter/material.dart';
import 'package:woodshop/context.dart';
import 'package:woodshop/pages/menu.dart';
import 'package:woodshop/pages/mybag.dart';
import 'package:woodshop/style.dart';

class DesignersPage extends StatelessWidget {
  const DesignersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> designers = [
      {
        "name": "Kane Steve",
        "quote":
            "Function and shape become more than just the sum of the parts",
        "location": "New York\nU.S.A.",
        "image": "assets/images/ds1.jpeg",
      },
      {
        "name": "Kelly Thulstrup",
        "quote":
            "Great design is shaped by passion and the wish to make a difference",
        "location": "Sydney\nAustralia",
        "image": "assets/images/ds2.jpeg",
      },
      {
        "name": "Mark Lee",
        "quote":
            "Great design is shaped by passion and the wish to make a difference",
        "location": "London\nU.K.",
        "image": "assets/images/ds3.jpeg",
      },
    ];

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
  padding: EdgeInsets.only(left:context.px(16)),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text("Designers", style: heading(context)),
      context.sbHeight(20),

      ...designers.map((item) {
        return Padding(
          padding: EdgeInsets.only(bottom: context.px(16)),
          child: Container(
            height: context.pxHeight(250),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.horizontal(left:Radius.circular(context.px(16))),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(60),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Padding(
              padding: EdgeInsets.all(context.px(12)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(context.px(12)),
                    child: Image.asset(
                      item["image"]!,
                      width: context.px(116),
                      height: context.pxHeight(210),
                      fit: BoxFit.cover,
                    ),
                  ),
                  context.sbWidth(12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item["name"]!, style: subheading(context)),
                        context.sbHeight(8),
                        Text(
                          item["quote"]!,
                          style: planetxt(context),
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Spacer(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              item["location"]!,
                              style: style145(context, color: Colors.black26),
                            ),
                            Icon(Icons.arrow_forward,
                                size: context.px(20), color: Colors.black26),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    ],
  ),
),

    );
  }
}
