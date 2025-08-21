import 'package:flutter/material.dart';
import 'package:woodshop/context.dart';
import 'package:woodshop/pages/menu.dart';
import 'package:woodshop/style.dart';
import 'package:woodshop/widget/button.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final TextEditingController currentPasswordController =
      TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: bgcolor,
      appBar: AppBar(
        backgroundColor: bgcolor,
        automaticallyImplyLeading: true,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back,size: 26,weight: 900,color: Colors.black,)),
        actions: [
          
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
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(context.px(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Text(
                'Password',
                style: heading(
                  context,
                ).copyWith(fontSize: context.sp(25), color: Colors.black),
              ),
              context.sbHeight(40),
              TextField(
                controller: currentPasswordController,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "Current Password",
                  hintStyle: TextStyle(fontSize: context.sp(16)),
                  border: const UnderlineInputBorder(),
                ),
              ),
              context.sbHeight(20),
        
              TextField(
                controller: newPasswordController,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "New password",
                  hintStyle: TextStyle(fontSize: context.sp(16)),
                  border: const UnderlineInputBorder(),
                ),
              ),
              context.sbHeight(20),
        
              TextField(
                controller: confirmPasswordController,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "Confirm New password",
                  hintStyle: TextStyle(fontSize: context.sp(16)),
                  border: const UnderlineInputBorder(),
                ),
              ),
        
              context.sbHeight(300),
        
              CustomBt(name: 'Change Password'),
              context.sbHeight(90),
            ],
          ),
        ),
      ),
    );
  }
}
