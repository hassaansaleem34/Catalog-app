import 'package:flutter/material.dart';
import 'package:flutter_catalog_1/widgets/drawer.dart';
import 'package:flutter_catalog_1/widgets/theme.dart';
import 'package:velocity_x/velocity_x.dart';

class headerapp extends StatelessWidget {
  const headerapp({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        " CatalogAPP".text.bold.xl5.color(MyTheme.darkblue).make(),
        "trending Products".text.xl2.make(),
      ],
    );
  }
}
