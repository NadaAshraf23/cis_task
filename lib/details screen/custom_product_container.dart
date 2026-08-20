import 'package:flutter/material.dart';

class CustomProductContainer extends StatelessWidget {
  const CustomProductContainer({super.key,  required this.isSelected, required this.widget});

  final Widget widget;
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      height: 90,
      decoration: BoxDecoration(
        color: Colors.white,borderRadius: BorderRadius.circular(20),border: Border.all( color: isSelected ? Colors.pink : Colors.grey,
        width: 2)
      ),
      child: widget,
    );
  }
}
