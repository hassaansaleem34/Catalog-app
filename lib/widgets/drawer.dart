import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class mydrawer extends StatelessWidget {
  const mydrawer({super.key});
  final image =
      "https://media.licdn.com/dms/image/C4D03AQGvqtk7TDjmpQ/profile-displayphoto-shrink_800_800/0/1656227672281?e=2147483647&v=beta&t=-gsC5jdS_BfmTrdM_BpZQ60tlH8U8WNYV_n3qM7nGwY";

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Colors.deepPurple,
        child: ListView(
          children: [
            DrawerHeader(
              padding: EdgeInsets.zero,

              child: UserAccountsDrawerHeader(
                margin: EdgeInsets.zero,
                decoration: BoxDecoration(color: Colors.deepPurple),

                accountName: Text("hassaan saleem"),
                accountEmail: Text("hassaansaleem34@gail.com"),
                currentAccountPicture: CircleAvatar(
                  backgroundImage: AssetImage("ha/ga/11.jpg"),
                ),
              ),
            ),
            ListTile(
              leading: Icon(CupertinoIcons.home, color: Colors.white),
              title: Text(
                "home",
                // ignore: deprecated_member_use
                textScaleFactor: 1.2,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ListTile(
              leading: Icon(
                CupertinoIcons.profile_circled,
                color: Colors.white,
              ),
              title: Text(
                "profile",
                // ignore: deprecated_member_use
                textScaleFactor: 1.2,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ListTile(
              leading: Icon(CupertinoIcons.mail, color: Colors.white),
              title: Text(
                "Email me ",
                // ignore: deprecated_member_use
                textScaleFactor: 1.2,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
