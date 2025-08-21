import 'package:flutter/material.dart';
import 'package:woodshop/context.dart';
import 'package:woodshop/pages/about.dart';
import 'package:woodshop/pages/blog.dart';
import 'package:woodshop/pages/chair.dart';
import 'package:woodshop/pages/collections.dart';
import 'package:woodshop/pages/explore.dart';
import 'package:woodshop/pages/gallery.dart';
import 'package:woodshop/pages/mybag.dart';
import 'package:woodshop/pages/profile.dart';
import 'package:woodshop/style.dart';






class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> menuItems = [
      {"title": "Explore", "page": const ExplorePage()},
      {"title": "Shop", "page": const ChairPage()},
      {"title": "Collection", "page": const CollectionsPage()},
      {"title": "Blog", "page": const BlogPage()},
      {"title": "Gallery", "page": const GalleryPage()},
      {"title": "About", "page": const DesignersPage()},
    ];

    final List<String> bottomItems = ["Profile", "Settings", "Log out"];

    return Scaffold(
      backgroundColor: const Color(0xFFFFE9CA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFE9CA),
        automaticallyImplyLeading: false,
        elevation: 0,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: context.px(16)),
            child: GestureDetector(
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => MyBagPage()));
              },
              child: Icon(Icons.shopping_bag,
                  color: Colors.black, size: context.px(30)),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(right: context.px(16)),
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child:
                  Icon(Icons.close, size: context.px(30), color: Colors.black),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(context.px(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            context.sbHeight(20),
            Row(
              children: [
                CircleAvatar(
                  radius: context.px(30),
                  backgroundImage: const AssetImage('assets/images/pf.jpg'),
                ),
                context.sbWidth(12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Jason Moosa', style: planetxt(context)),
                    Text('jasonm@gmail.com', style: style1(context)),
                  ],
                )
              ],
            ),
            context.sbHeight(40),
            ...List.generate(menuItems.length, (index) {
              final item = menuItems[index];
              final bool isSelected = selectedIndex == index;

              return Padding(
                padding: EdgeInsets.only(bottom: context.px(20)),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => item["page"]),
                    );
                  },
                  child: IntrinsicWidth(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item["title"],
                          style: subheading(context).copyWith(
                            color: isSelected ? Colors.grey : Colors.black,
                          ),
                        ),
                        if (isSelected)
                          Container(
                            margin: EdgeInsets.only(top: 4),
                            height: 2,
                          
                            color: btcolor,
                          ),
                      ],
                    ),
                  ),
                ),
              );
            }),
            const Spacer(),
            ...bottomItems.map((title) => Padding(
                  padding: EdgeInsets.only(bottom: context.px(10)),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(context,
                      MaterialPageRoute(builder: (context)=>ProfilePage()));
                    },
                    child: Text(title, style: style145(context))),
                )),
            context.sbHeight(100)
          ],
        ),
      ),
    );
  }
}
