import 'package:flutter/material.dart';
import 'package:woodshop/context.dart';
import 'package:woodshop/pages/login.dart';
import 'package:woodshop/style.dart';
import 'package:woodshop/widget/button.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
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
                      Navigator.pop(context);
                    },
                    child: Text('Login', style: subheading(context))),
                ),
                context.sbHeight(10),
                Text('Create account', style: heading(context)),
                context.sbHeight(10),
                Text('Sign up and start shopping', style: planetxt(context)),
                context.sbHeight(35),
                TextField(
                  style: planetxt(context),
                  textAlignVertical: TextAlignVertical.center,
                  decoration: InputDecoration(
                    labelText: 'Your Email',
                    labelStyle:subheading(context).copyWith(color: Colors.black26), 
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: btcolor, width: 2),
                    ),
                  ),
                ),
                context.sbHeight(15),
                TextField(
                  style: planetxt(context),
                  textAlignVertical: TextAlignVertical.center,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: btcolor, width: 2),
                    ),
                    labelStyle: subheading(context).copyWith(color: Colors.black26),
                  ),
                ),
                context.sbHeight(15),
              
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(context,
                    MaterialPageRoute(builder: (context)=>
                    LoginPage()));
                  },
                  child: CustomBt(name: 'Sign up')),
                context.sbHeight(25),
                Container(
        height: context.pxHeight(60),
        width: double.infinity,
        decoration:BoxDecoration(
          border: Border.all(color: Colors.black38,width: 2),
          borderRadius: context.radius(30)
        ),
        child: Center(child: Text("Continue with Facebook",style: style145(context),))
      ),
                context.sbHeight(25),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Terms of use ",style: planetxt(context).copyWith(color: Colors.black54),),
          Text("and ",style: planetxt(context).copyWith(color: Colors.black26),),
          Text("Privacy policy",style: planetxt(context).copyWith(color: Colors.black54),),
      
      
        ],
      ),
                context.sbHeight(25),
      
      
              ],
            ),
          ),
          Expanded(child: Image.asset('assets/images/signup.jpg',fit: BoxFit.cover,width: double.infinity,))
        ],
      ),
    );
  }
}
