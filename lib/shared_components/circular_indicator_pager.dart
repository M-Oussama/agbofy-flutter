import 'package:flutter/material.dart';
import '/constants.dart';


class CircleIndicatorBar extends StatelessWidget {
  bool isActive;
  Color indicatorColor;

  CircleIndicatorBar(this.isActive,
      {Key? key, this.indicatorColor = const Color(0xFFB1B1B1)})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 150),
      margin: EdgeInsets.symmetric(horizontal: 4),
      height: isActive ? 10 : 6,
      width: isActive ? 26 : 6,
      decoration: BoxDecoration(
        color: isActive ? primaryColor : indicatorColor,
        borderRadius: BorderRadius.all(
          Radius.circular(
            12,
          ),
        ),
      ),
    );
  }
}
