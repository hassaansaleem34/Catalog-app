import 'package:flutter/material.dart';
import 'package:flutter_catalog_1/pages/detail_page.dart';
import 'package:flutter_catalog_1/pages/home_page.dart';
import 'package:flutter_catalog_1/pages/home_widgets/catalogimage.dart';
import 'package:flutter_catalog_1/pages/models/catalog.dart';
import 'package:velocity_x/velocity_x.dart';

class cataloglist extends StatelessWidget {
  const cataloglist({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      
      shrinkWrap: true,
      itemCount: view.product.length,
      itemBuilder: (BuildContext context, int index) {
        final catalog = view.product[index];
        return InkWell(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => detailspage(catalog: catalog),
            ),
          ),
          child: catalogitem(catalog: catalog),
        );
        
      },
      
    );
  }
}
class catalogitem extends StatelessWidget {
  final item catalog;

  const catalogitem({super.key, required this.catalog});

  @override
  Widget build(BuildContext context) {
    return VxBox(
      child: Row(
        children: [
          Hero(
            tag: Key(catalog.id.toString()),
            child: image(pic: catalog.image),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                catalog.name.text.bold.xl2
                    .color(Colors.deepPurpleAccent)
                    .make(),
                catalog.desc.text.textStyle(context.captionStyle).make(),
                OverflowBar(
                  alignment: MainAxisAlignment.spaceBetween,
                  children: [
                    "\$${catalog.price}".text.bold.xl.make(),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber,
                      ),
                      child: "Buy".text.xl
                          .hexColor("#FFFFFF")
                          .make(), // White color
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ).white.roundedLg.square(180).make().py(16);
  }
}