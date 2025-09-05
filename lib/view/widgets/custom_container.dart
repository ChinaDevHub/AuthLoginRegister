import 'package:flutter/material.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({
    super.key,
    required this.width,
    required this.height,
    required this.borderRadius,
    required this.child,
    required this.color,
  });

  final double width;
  final double height;
  final Color color;
  final BorderRadius borderRadius;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color,
          borderRadius: borderRadius,
          boxShadow: [BoxShadow()],
        ),
        child: child,
      ),
    );
  }
}
