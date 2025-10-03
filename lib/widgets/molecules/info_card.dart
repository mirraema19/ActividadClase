import 'package:flutter/material.dart';
import 'package:app3/widgets/atoms/custom_icon.dart';
import 'package:app3/widgets/atoms/custom_text.dart';

class InfoCard extends StatelessWidget {
  final IconData iconData;
  final String title;
  final String description;
  final Color? backgroundColor;
  final Color? iconColor;
  final Color? titleColor;
  final Color? descriptionColor;

  const InfoCard({
    super.key,
    required this.iconData,
    required this.title,
    required this.description,
    this.backgroundColor,
    this.iconColor,
    this.titleColor,
    this.descriptionColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: backgroundColor ?? Colors.blue.shade50,
      margin: const EdgeInsets.all(16.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            CustomIcon(
              iconData,
              color: iconColor ?? Colors.blue,
              size: 30.0,
            ),
            const SizedBox(height: 10),
            CustomText(
              title,
              color: titleColor ?? Colors.blue.shade900,
              fontSize: 18.0,
              fontWeight: FontWeight.bold,
            ),
            const SizedBox(height: 5),
            CustomText(
              description,
              color: descriptionColor ?? Colors.grey.shade700,
              fontSize: 14.0,
            ),
          ],
        ),
      ),
    );
  }
}