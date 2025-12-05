import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/corner_provider.dart';

class CornerBox extends StatelessWidget {
  const CornerBox({super.key});

  @override
  Widget build(BuildContext context) {
    final corners = context.watch<CornerProvider>();

    return Container(
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(corners.topLeft),
          topRight: Radius.circular(corners.topRight),
          bottomLeft: Radius.circular(corners.bottomLeft),
          bottomRight: Radius.circular(corners.bottomRight),
        ),
      ),
    );
  }
}
