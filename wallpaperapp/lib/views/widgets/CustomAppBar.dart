import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  final String word1;
  final String word2;

  CustomAppBar({super.key, required this.word1, required this.word2});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          text: word1,
          style: TextStyle(
            color: Colors.white, // White color for word1
            fontSize: 28, // Same size as home screen
            fontWeight: FontWeight.w600,
            shadows: [
              BoxShadow(
                color: Colors.white.withOpacity(0.6),
                blurRadius: 5,
                offset: Offset(0, 2),
              ),
            ],
          ),
          children: [
            TextSpan(
              text: " $word2",
              style: TextStyle(
                color: Colors.white, // White color for word2 as well
                fontSize: 28, // Same size as home screen
                fontWeight: FontWeight.w600,
                shadows: [
                  BoxShadow(
                    color: Colors.white.withOpacity(0.6),
                    blurRadius: 5,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
