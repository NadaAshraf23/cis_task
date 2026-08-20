import 'package:flutter/material.dart';

class BottomBarWidget extends StatelessWidget {
  final String price;
  final String cents;
  final VoidCallback onAddToCart;

  const BottomBarWidget({
    super.key,
    required this.price,
    required this.cents,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:  EdgeInsets.symmetric(horizontal: 40, vertical: 40),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          RichText(
            text: TextSpan(
              style: TextStyle(color: Colors.black),
              children: [
                TextSpan(
                  text: price,
                  style:  TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(
                  text: cents,
                  style:  TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,color: Colors.grey[800]
                  ),
                ),
              ],
            ),
          ),

          ElevatedButton(
            onPressed: onAddToCart,
            style: ElevatedButton.styleFrom(
              backgroundColor:  Color(0xFFEE4D69),
              padding:  EdgeInsets.symmetric(horizontal: 38, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 0,
            ),
            child:  Row(
              children: [
                Text(
                  'Add To Cart',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(width: 12),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                  color: Colors.white,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}