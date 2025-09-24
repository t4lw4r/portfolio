import 'package:flutter/material.dart';
import 'package:wallpaperapp/model/categoryModel.dart';
import 'package:wallpaperapp/views/screen/category.dart';

class Catblock extends StatelessWidget {
  final CategoryModel category;

  const Catblock({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CategoryScreen(category: category.catName),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        height: 110,
        width: 170,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // 🌟 Glow behind the image
            Container(
              height: 110,
              width: 170,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: Colors.white.withOpacity(0.2),
                    blurRadius: 20,
                    spreadRadius: 5,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
            ),

            // ategory Image
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                category.catImgUrl,
                height: 110,
                width: 170,
                fit: BoxFit.cover,
              ),
            ),

            //Gradient overlay
            Container(
              height: 110,
              width: 170,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: [Colors.black.withOpacity(0.5), Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
            ),

            // Category name
            Positioned(
              bottom: 12,
              left: 15,
              child: Text(
                category.catName.toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  shadows: [
                    Shadow(
                      color: Colors.black,
                      blurRadius: 6,
                      offset: Offset(1, 1),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
