import 'package:flutter/material.dart';
import 'package:woodshop/context.dart';
import 'package:woodshop/pages/explore.dart';
import 'package:woodshop/pages/signup.dart';
import 'package:woodshop/style.dart';
import 'package:woodshop/widget/button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool istrue=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgcolor,
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: context.px(30)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                context.sbHeight(60),
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(context, 
                      MaterialPageRoute(builder: (context)=>SignUpPage()));
                    },
                    child: Text('Sign up', style: subheading(context))),
                ),
                context.sbHeight(10),
                Text('Welcome back!', style: heading(context)),
                context.sbHeight(10),
                Text('Log back into your account', style: planetxt(context)),
                context.sbHeight(40),
                TextField(
                  style: planetxt(context),
                  textAlignVertical: TextAlignVertical.center,
                  decoration: InputDecoration(
                    hintText: 'Your Email',
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: btcolor, width: 2),
                    ),
                    hintStyle: subheading(context),
                  ),
                ),
                context.sbHeight(15),
                TextField(
                  style: planetxt(context),
                  textAlignVertical: TextAlignVertical.center,
                  decoration: InputDecoration(
                    hintText: 'Password',
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: btcolor, width: 2),
                    ),
                    hintStyle: subheading(context),
                  ),
                ),
                context.sbHeight(15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Switch(
                          activeColor: Colors.white,
                          activeTrackColor: btcolor,
                          inactiveThumbColor: Colors.white,
                          inactiveTrackColor: Colors.grey,
                          value: istrue, onChanged:(value){
                          setState(() {
                            istrue=value;
                          });
                        }),
                        context.sbWidth(10),
                        Text('Reminder',style:style145(context) ,)
                      ],
                    ),
                    Text('Forgot?',style: style145(context),),
      
                  ],
                ),
                context.sbHeight(25),
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(context,
                    MaterialPageRoute(builder: (context)=>
                    ExplorePage()));
                  },
                  child: CustomBt(name: 'Login')),
                context.sbHeight(40),
      
      
      
              ],
            ),
          ),
          Expanded(child: Image.asset('assets/images/login.jpeg',fit: BoxFit.cover,width: double.infinity,))
        ],
      ),
    );
  }
}
