import 'package:flutter/material.dart';
import 'package:flutter_catalog_1/pages/models/catalog.dart';
import 'package:flutter_catalog_1/widgets/drawer.dart';
import 'package:flutter_catalog_1/widgets/theme.dart';
import 'package:velocity_x/velocity_x.dart';

class detailspage extends StatelessWidget {
  final item catalog;

  const detailspage({super.key, required this.catalog});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 20.0,

      child: Scaffold(
        drawer: const mydrawer(),
        appBar: AppBar(),

        backgroundColor: Colors.white10,
        bottomNavigationBar: SingleChildScrollView(
          child: Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: OverflowBar(
              alignment: MainAxisAlignment.spaceBetween,
              children: [
                "\$${catalog.price}".text.bold.xl.make(),
                SizedBox(
                  width: 160, // 👈 Jitni width chahiye yahan set karo
                  height: 45,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                    ),
                    child: "Buy".text.xl.white.make(),
                  ).w20(context),
                ),
              ],
            ),
          ),
        ),
        body: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Hero(
                  tag: Key(catalog.id.toString()),
                  child: Image.network(catalog.image, fit: BoxFit.cover),
                ).h32(context), // ✅ Hero image with fixed height
                VxArc(
                  height: 30.0,
                  edge: VxEdge.top,
                  arcType: VxArcType.convey,
                  child: Container(
                    width: context.screenWidth,
                    color: const Color.fromARGB(255, 224, 220, 220),
                    padding: const EdgeInsets.all(120), // ✅ Reduced padding
                    child: Column(
                      children: [
                        catalog.name.text.bold.xl4
                            .color(Colors.black)
                            .center
                            .maxLines(1)
                            .make(),
                        catalog.desc.text.xl
                            .textStyle(context.captionStyle)
                            .center
                            .maxLines(1)
                            .make(),
                        10.heightBox,
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
