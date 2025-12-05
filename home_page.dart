import 'package:flutter/material.dart';
import 'widgets/corner_box.dart';
import 'widgets/sliders_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter Demo Home Page"),
        centerTitle: true,
      ),
      body: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            CornerBox(),
            SizedBox(height: 40),
            SlidersSection(),
          ],
        ),
      ),
    );
  }
}
