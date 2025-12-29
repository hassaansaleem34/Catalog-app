
import 'package:flutter/material.dart';
import 'package:flutter_catalog_1/widgets/theme.dart';
import 'package:velocity_x/velocity_x.dart';

class image extends StatelessWidget {
  final String pic;

  const image({super.key, required this.pic});

  @override
  Widget build(BuildContext context) {
    return Image.network(pic).box.color(MyTheme.blue).make().p16().w40(context);
  }
}