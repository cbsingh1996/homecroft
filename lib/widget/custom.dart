import 'package:flutter/material.dart';
import 'package:woodshop/context.dart';
import 'package:woodshop/style.dart';

class CustomProduct extends StatelessWidget {
  final double height;
  final String image;
  final String name;
  final String price;
  const CustomProduct({
    super.key,
    required this.height,
    required this.image,
    required this.name,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    double hg = height;
    final l = hg + context.px(70);
    return SizedBox(
      width: context.px(164),
      height: l,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: context.radius(8),
            child: Image.asset(
              image,
              fit: BoxFit.cover,
              height: context.pxHeight(height),
              width: context.px(164),
            ),
          ),
          context.sbHeight(5),
          Text(name, style: style1(context)),
          Text(price, style: planetxt(context)),
        ],
      ),
    );
  }
}

class CustomCard extends StatefulWidget {
  final String image;
  final String str1;
  final double str2;
  const CustomCard({super.key,required this.image,required this.str1,required this.str2,});

  @override
  State<CustomCard> createState() => _CustomCardState();
}

class _CustomCardState extends State<CustomCard> {
  int num=1;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: context.radius(16),
            child: Image.asset(
              widget.image,
              fit: BoxFit.cover,
              height: context.pxHeight(100),
              width: context.px(100),
            ),
          ),
          context.sbWidth(15),
          Expanded(
            child: SizedBox(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.str1,style: subheading(context),),
                  Text('${widget.str2}',style: subheading(context).copyWith(fontWeight: FontWeight.w400),),
                  context.sbHeight(10),
                    
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Color: Cherry',style: style1(context),),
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
          )
        ],
      ),
    );
  }
}



class CategoryCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String actionText;
  final String imagePath; 

  const CategoryCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.actionText,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.pxHeight(150),
      width: context.px(300),
      margin: EdgeInsets.symmetric(vertical: context.pxHeight(8)),
      padding: EdgeInsets.all(context.px(12)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: context.radius(20),
       
      ),
      child: Row(
        children: [
         Image.asset(imagePath,width: context.px(90),fit: BoxFit.cover,),
          context.sbWidth(12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: subheading(context)
                ),
                context.sbHeight(4),
                Text(
                  subtitle,
                  style:style145(context),
                  maxLines: 2,
                ),
        
                Spacer(),
                Text(
                  actionText,
                  style: style145(context,color: Colors.amber[700],)
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
