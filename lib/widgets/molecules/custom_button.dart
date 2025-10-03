import 'package:flutter/material.dart';
import 'package:app3/widgets/atoms/custom_icon.dart';
import 'package:app3/widgets/atoms/custom_text.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final IconData iconData;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? iconColor;

  const CustomButton({
    super.key,
    required this.text,
    required this.iconData,
    required this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor ?? Theme.of(context).primaryColor,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
      ),
      onPressed: onPressed,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          CustomIcon(
            iconData,
            color: iconColor ?? textColor ?? Colors.white,
            size: 20.0,
          ),
          const SizedBox(width: 8),
          CustomText(
            text,
            color: textColor ?? Colors.white,
            fontSize: 16.0,
            fontWeight: FontWeight.bold,
          ),
        ],
      ),
    );
  }
}