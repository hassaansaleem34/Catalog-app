import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_catalog_1/pages/models/catalog.dart';

class sell extends StatelessWidget {
  final item Item;

  const sell({super.key, required this.Item}) : assert(Item != null);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10.0,
      child: ListTile(
        onTap: () {
          print("iphonexsmax");
        },
        leading: Image.asset("ha/ga/6009875cv12d.jpg"),
        title: Text(Item.name),
        subtitle: Text(Item.desc),
        trailing: Text(
          "\$${Item.price}",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: CupertinoColors.destructiveRed,
          ),
        ),
        
      ),
    );
  }
}
