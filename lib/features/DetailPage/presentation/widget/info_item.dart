import 'package:flutter/material.dart';

import '../../../../app/app_colors.dart';


class InfoItem extends StatelessWidget {
  const InfoItem({
    super.key,   this.icon = Icons.check,   this.text = 'text',
  });
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 4,
      children: [
        // icon
        Icon(icon, color: AppColors.iconsColor),
        // text
        Text(text, style: TextStyle(color: Colors.grey)),
      ],
    );
  }
}