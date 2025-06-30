import 'package:flutter/material.dart';
import 'package:flutter_catalog_1/widgets/drawer.dart';

class homepage extends StatelessWidget {
  final int days = 90;

  const homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("catalog app")),
      body: Center(child: Container(child: Text("welcome $days my $days dev"))),
      drawer: mydrawer(),
    );
  }
}
