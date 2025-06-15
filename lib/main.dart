import 'package:flutter/material.dart';
import 'package:flutter_catalog_1/home_page.dart';

void main() {
  runApp(MyAPP());
}

class MyAPP extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:homepage(),
    );
  }
}
