import 'package:flutter/material.dart';
import 'package:flutter_catalog_1/pages/models/catalog.dart';
import 'package:flutter_catalog_1/pages/models/item_wigdet.dart';
import 'package:flutter_catalog_1/widgets/drawer.dart';

class homepage extends StatelessWidget {
  final int days = 90;

  const homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("catalog app", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
      
        child: ListView.builder(
          itemCount: view.product.length,
          itemBuilder: (context, index) {
            return sell(Item: view.product[index]);
          },
        ),
      ),
      drawer: mydrawer(),
    );
  }
}
