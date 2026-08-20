import 'package:flutter/material.dart';

class CustomOption extends StatelessWidget {
  const CustomOption({super.key, required this.icon, required this.title, required this.rightWidget, this.onTap});
  final IconData icon;
  final String title;
  final Widget rightWidget;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: Row(
        children: [

          Container(
            width: 60,height: 60,
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.pink.shade50,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color:  Color(0xFFEE4D69),
              size: 25,
            ),
          ),
       SizedBox(width: 12),

          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        Spacer(),

          rightWidget,
        ],
      ),
    );
  }
}