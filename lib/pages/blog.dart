import 'package:flutter/material.dart';
import 'package:woodshop/context.dart';
import 'package:woodshop/pages/menu.dart';
import 'package:woodshop/pages/mybag.dart';
import 'package:woodshop/style.dart';

class BlogPage extends StatefulWidget {
  const BlogPage({super.key});

  @override
  State<BlogPage> createState() => _BlogPageState();
}

class _BlogPageState extends State<BlogPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgcolor,
      appBar: AppBar(
        backgroundColor: bgcolor,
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
              size: context.px(30),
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
                size: context.px(30),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          context.sbHeight(5),

          Padding(
        padding: EdgeInsets.symmetric(horizontal: context.px(20)),
            child: Text("Blog", style: heading(context)),
          ),
          context.sbHeight(20),
          SizedBox(
            height: context.pxHeight(330),
            child: ListView(
                  padding: EdgeInsets.symmetric(horizontal: context.px(20)),
              scrollDirection: Axis.horizontal,
              children: [
                CustomBlog(image: 'assets/images/bl1.jpeg'),
                context.sbWidth(15),
                CustomBlog(image: 'assets/images/bl2.jpg'),
                context.sbWidth(15),
                CustomBlog(image: 'assets/images/bl1.jpg'),
              ],
            ),
          ),
           context.sbHeight(30),
            Padding(
                padding: EdgeInsets.symmetric(horizontal: context.px(20)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   Text('Simple Lifestyle',style: subheading(context),),
                   Text('View all',style: style145(context,color:Colors.yellow ),)
                ],
              ),
            ),
            context.sbHeight(22),
             SizedBox(
               height: context.pxHeight(220),
               child: ListView(
        padding: EdgeInsets.symmetric(horizontal: context.px(20)),
                 scrollDirection: Axis.horizontal,
                 children: [
                   CustomBlog1(image: 'assets/images/bl3.jpeg'),
                   context.sbWidth(15),
                   CustomBlog1(image: 'assets/images/bl4.jpeg'),
                   context.sbWidth(15),
                   CustomBlog1(image: 'assets/images/bl5.jpeg'),
                 ],
               ),
             ),

        ],
      ),
    );
  }
}

class CustomBlog extends StatelessWidget {
  final String image;
  const CustomBlog({super.key,required this.image});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: context.px(320),
      height: context.pxHeight(330),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: context.radius(16),
            child: Image.asset(
              image,
              width: context.px(320),
              height: context.pxHeight(330),
              fit: BoxFit.cover,
            ),
          ),

          Positioned(
            bottom: context.pxHeight(30),
            left: context.px(20),
            child: Column(
              children: [
                Text(
                  "Home Decor",
                  style: style1(
                    context,
                    color: Colors.black54,
                  ).copyWith(fontWeight: FontWeight.w600),
                ),

                context.sbHeight(8),

                Text(
                  "Minmalist\nStyle Decor",
                  style: subheading(context)
                ),
              ],
            ),
          ),
          Positioned(
            bottom: context.pxHeight(30),
            right: context.px(20),
            child: Icon(Icons.arrow_forward_outlined,size: context.px(26),color: Colors.black,))
        ],
      ),
    );
  }
}

class CustomBlog1 extends StatelessWidget {
  final String image;
  const CustomBlog1({super.key,required this.image});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: context.px(145),
      height: context.pxHeight(220),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: context.radius(16),
            child: Image.asset(
              image,
              width: context.px(320),
              height: context.pxHeight(330),
              fit: BoxFit.cover,
            ),
          ),

          Positioned(
            bottom: context.pxHeight(20),
            left: context.px(20),
            child: Column(
              children: [
                Text(
                  "Show your\nhome",
                  style: style1(
                    context,
                    color: Colors.black54,
                  ).copyWith(fontWeight: FontWeight.w600),
                ),

                context.sbHeight(8),

              ],
            ),
          ),
        ],
      ),
    );
  }
}
