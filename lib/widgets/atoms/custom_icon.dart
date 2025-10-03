import 'package:flutter/material.dart';

class CustomIcon extends StatelessWidget {
  final IconData iconData;
  final Color? color;
  final double? size;

  const CustomIcon(
    this.iconData, {
    super.key,
    this.color,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Icon(
      iconData,
      color: color ?? Colors.black,
      size: size ?? 24.0,
    );
  }
}