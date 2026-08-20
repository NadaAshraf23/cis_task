import 'package:flutter/material.dart';

class ColorDots extends StatelessWidget {
  const ColorDots({super.key, required this.color, required this.isSelected, this.onTap});
  final Color color;
  final bool isSelected;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child:
      Container(
        margin:  EdgeInsets.only(left:15),
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(
              color: isSelected ?  Color(0xFFEE4D69) : Colors.grey.shade300,
              width: 2,
            ),
          ),
        ),

    );
  }
}
