import 'package:flutter/material.dart';
import 'package:flutter_catalog_1/login_page.dart';
import 'package:flutter_catalog_1/pages/home_page.dart';
import 'package:flutter_catalog_1/pages/routes.dart';
import 'package:flutter_catalog_1/widgets/theme.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(MyAPP());
}

class MyAPP extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.light,
      theme: MyTheme.Lighttheme(context),
      darkTheme: MyTheme.darkTheme(context),
      debugShowCheckedModeBanner: false,

      initialRoute: "/",
      routes: {
        "/": (context) => LoginPage(),
        Myroutes.homeroute: (context) => homepage(),
      },
    );
  }
}
