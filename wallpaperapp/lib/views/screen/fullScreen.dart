import 'package:flutter/material.dart';
import 'package:gallery_saver/gallery_saver.dart';
import 'package:permission_handler/permission_handler.dart';

class FullScreen extends StatefulWidget {
  final String imgurl;

  FullScreen({super.key, required this.imgurl});

  @override
  _FullScreenState createState() => _FullScreenState();
}

class _FullScreenState extends State<FullScreen> {
  Color backButtonColor = Colors.white;

  Future<void> _downloadImage(BuildContext context) async {
    // Request permissions
    var status = await Permission.storage.status;
    if (!status.isGranted) {
      await Permission.storage.request();
    }

    // to save image
    await GallerySaver.saveImage(widget.imgurl).then((bool? success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success == true
              ? 'Wallpaper saved to gallery!'
              : 'Failed to save wallpaper.'),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.black,
        title: Text(
          "Image View",
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: Positioned(
          top: 40,
          left: 20,
          child: MouseRegion(
            onEnter: (_) {
              setState(() {
                backButtonColor = Colors.blue;
              });
            },
            onExit: (_) {
              setState(() {
                backButtonColor = Colors.white;
              });
            },
            child: IconButton(
              icon: Icon(Icons.arrow_back, size: 30, color: backButtonColor),
              onPressed: () => Navigator.pop(context), // previous screen
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          // Background Image
          Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(widget.imgurl),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // "Save Wallpaper" Button
          Positioned(
            bottom: 30,
            left: 50,
            right: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () => _downloadImage(context),
              child: Text(
                "Save Wallpaper",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
