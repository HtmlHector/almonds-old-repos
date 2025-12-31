import 'package:flutter/material.dart';

class DrawHandle extends StatelessWidget {
  const DrawHandle({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.only(top: 12, bottom: 6),
        width: 50,
        height: 5,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(200),
        ),
      ),
    );
  }
}
