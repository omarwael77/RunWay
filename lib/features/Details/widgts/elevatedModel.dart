import 'package:flutter/material.dart';


class elevatedModel extends StatelessWidget {
  final String title;
  final VoidCallback onPresed;
  elevatedModel({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
    required this.title,
    required this.onPresed,
  });

  final double screenWidth;
  final double screenHeight;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: screenWidth ,
      height: screenHeight * 0.068,
      child: ElevatedButton(
        onPressed: onPresed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8), // حواف شارب
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20),
               ),
    ),
     );
  }
}