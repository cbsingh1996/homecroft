import 'package:flutter/material.dart';
import 'package:woodshop/context.dart';
import 'package:woodshop/pages/getway.dart';
import 'package:woodshop/pages/menu.dart';
import 'package:woodshop/pages/mybag.dart';
import 'package:woodshop/pages/password.dart';
import 'package:woodshop/style.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool appNotification = true;
  bool changePasswordToggle = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgcolor,
      appBar: AppBar(
        backgroundColor: bgcolor,
        automaticallyImplyLeading: true,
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
      body: SingleChildScrollView(
        padding: EdgeInsets.all(context.px(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: context.px(40),
                  backgroundImage: const AssetImage('assets/images/pf.jpg'),
                ),
                context.sbWidth(16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Jason Moosa",
                          style: TextStyle(
                            fontSize: context.sp(18),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        context.sbWidth(6),
                        Icon(Icons.edit, size: context.px(16)),
                      ],
                    ),
                    context.sbHeight(4),
                    Text(
                      "jasonm@gmail.com",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: context.sp(14),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            context.sbHeight(24),

            Text(
              "Account",
              style: TextStyle(
                color: Colors.grey,
                fontSize: context.sp(14),
                fontWeight: FontWeight.bold,
              ),
            ),

            context.sbHeight(30),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                "Location",
                style: TextStyle(fontSize: context.sp(16)),
              ),
              trailing: Icon(Icons.chevron_right, size: context.px(20)),
              onTap: () {},
            ),
            context.sbHeight(6),
            const Divider(),
            context.sbHeight(6),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                "Change Password",
                style: TextStyle(fontSize: context.sp(16)),
              ),
              trailing: Icon(Icons.chevron_right, size: context.px(20)),
              onTap: () {Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ChangePasswordPage()),);},
            ),
            context.sbHeight(6),
            const Divider(),
            context.sbHeight(6),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                "Shipping",
                style: TextStyle(fontSize: context.sp(16)),
              ),
              trailing: Icon(Icons.chevron_right, size: context.px(20)),
              onTap: () {},
            ),
            context.sbHeight(6),
            const Divider(),
            context.sbHeight(6),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                "Add Card",
                style: TextStyle(fontSize: context.sp(16)),
              ),
              trailing: Icon(Icons.chevron_right, size: context.px(20)),
              onTap: () { Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => AddCardPage()),);},
            ),

            context.sbHeight(40),

            Text(
              "Notifications",
              style: TextStyle(
                color: Colors.grey,
                fontSize: context.sp(14),
                fontWeight: FontWeight.bold,
              ),
            ),
            context.sbHeight(25),

            SwitchListTile(
            activeTrackColor: btcolor,
              inactiveThumbColor: Colors.white,
              inactiveTrackColor: Colors.black54,
              contentPadding: EdgeInsets.zero,
              title: Text(
                "App Notifications",
                style: TextStyle(fontSize: context.sp(16)),
              ),
              value: appNotification,
              onChanged: (val) {
                setState(() => appNotification = val);
              },
            ),
            SwitchListTile(
              activeTrackColor: btcolor,
              inactiveThumbColor: Colors.white,
              inactiveTrackColor: Colors.black54,
              contentPadding: EdgeInsets.zero,
              title: Text(
                "Change Password",
                style: TextStyle(fontSize: context.sp(16)),
              ),
              value: changePasswordToggle,
              onChanged: (val) {
                setState(() => changePasswordToggle = val);
              },
            ),
          ],
        ),
      ),
    );
  }
}
