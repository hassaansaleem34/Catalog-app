import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_catalog_1/pages/detail_page.dart';
import 'package:flutter_catalog_1/pages/home_widgets/catalogheader.dart';
import 'package:flutter_catalog_1/pages/home_widgets/cataloglist.dart';
import 'package:flutter_catalog_1/pages/models/catalog.dart';
import 'package:flutter_catalog_1/pages/models/item_wigdet.dart';
import 'package:flutter_catalog_1/widgets/drawer.dart';
import 'package:flutter_catalog_1/widgets/theme.dart';
import 'dart:convert';
import 'package:velocity_x/velocity_x.dart';

class homepage extends StatefulWidget {
  const homepage({super.key});

  @override
  State<homepage> createState() => _homepageState();
}

class _homepageState extends State<homepage> {
  final int days = 90;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loaddata();
  }

  void loaddata() async {
    await Future.delayed(Duration(seconds: 2));
    try {
      print("🔄 Trying to load catalog.json...");
      final catalogjson = await rootBundle.loadString("ha/files/catalog.json");
      print("✅ JSON file loaded!");

      final decodedata = jsonDecode(catalogjson);
      print("🧾 Decoded data: $decodedata");

      // decodedata is a List<dynamic>
      view.product = List.from(
        decodedata,
      ).map<item>((product) => item.fromMap(product)).toList();

      print("✅ Mapped to Item objects: ${view.product}");

      setState(() {});
    } catch (e) {
      print("❌ Error loading JSON: $e");
    }
  }

  // loaddata() async {
  //   final catalogjson = await rootBundle.loadString("ha/files/catalog.json");
  //   final decodedata = jsonDecode(catalogjson);
  //   var productsdata = decodedata["products"];

  //   view.product = List.from(
  //     productsdata,
  //   ).map<item>((product) => item.fromMap(product)).toList();

  //   setState(() {});
  // }

  @override
  Widget build(BuildContext context) {
    // final dummylist = List.generate(9, (index) => view.product[index]);
    return Scaffold(
      backgroundColor: MyTheme.creamwhite,
      appBar: AppBar(title: "".text.make()),
      drawer: const mydrawer(),
      body: SafeArea(
        child: Container(
          padding: Vx.m32,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              headerapp(),
              if (view.product.isNotEmpty)
                cataloglist().expand()
              else
                CircularProgressIndicator().py16().centered(),
            ],
          ),
        ),
      ),
    );
  }
}
