import 'package:flutter/material.dart';
import 'package:kgb/constant/config.dart';

class BasicBackground extends StatelessWidget {
  final Widget child;
  const BasicBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Stack(
      children: [
        Positioned(
          // TODO might me Temp solutiuon check it more
          top: size.height * .65,
          // bottom: -50,
          left: 0,
          child: Image.asset(
            SKImages.leftBottom,
            scale: 2,
          ),
        ),
        Positioned(
          top: 20,
          right: 0,
          child: Image.asset(
            SKImages.rightTop,
          ),
        ),
        child,
      ],
    );
  }
}
