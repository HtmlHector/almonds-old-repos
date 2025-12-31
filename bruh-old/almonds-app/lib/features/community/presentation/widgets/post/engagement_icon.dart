import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class EngagementIcon extends StatefulWidget {
  EngagementIcon({super.key});

  @override
  State<EngagementIcon> createState() => _EngagementIconState();
}

class _EngagementIconState extends State<EngagementIcon> {
  bool isFilled = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isFilled = true;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
        decoration: BoxDecoration(
          color: isFilled ? Colors.black : Colors.transparent,
          border: Border.all(width: 1),
          borderRadius: BorderRadius.circular(811),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FaIcon(
              FontAwesomeIcons.solidHeart,
              size: 14,
              color: isFilled ? Colors.white : Colors.black,
            ),
            const SizedBox(width: 6),
            Text(
              "14",
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isFilled ? Colors.white : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
