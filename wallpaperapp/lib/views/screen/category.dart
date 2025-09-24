import 'package:flutter/material.dart';
import 'package:wallpaperapp/controller/apiOper.dart';
import 'package:wallpaperapp/model/photosModel.dart';
import 'package:wallpaperapp/views/screen/fullScreen.dart';
import 'package:wallpaperapp/views/widgets/CustomAppBar.dart';

class CategoryScreen extends StatefulWidget {
  final String category;

  const CategoryScreen({super.key, required this.category});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  List<Photosmodel> categoryWallpapers = [];
  Color backButtonColor = Colors.white;

  Map<String, String> categoryBackgrounds = {
    "Nature":
        "https://images.pexels.com/photos/248159/pexels-photo-248159.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
    "Cars":
        "https://images.pexels.com/photos/70912/pexels-photo-70912.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
    "Animals":
        "https://images.pexels.com/photos/792381/pexels-photo-792381.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
  };

  getCategoryWallpaper() async {
    categoryWallpapers = await apiOperations.searchWallpapers(widget.category);
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    getCategoryWallpaper();
  }

  @override
  Widget build(BuildContext context) {
    String backgroundImage = categoryBackgrounds[widget.category] ??
        "https://images.pexels.com/photos/158063/bellingrath-gardens-alabama-landscape-scenic-158063.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1";

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.black,
        title: CustomAppBar(
          word1: "Lumi",
          word2: "Wall",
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
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Image.network(
                  backgroundImage,
                  height: 160,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Container(
                  height: 160,
                  width: double.infinity,
                  color: Colors.black38,
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: 45,
                  child: Column(
                    children: [
                      Text(
                        "Category",
                        style: TextStyle(
                          fontSize: 17,
                          color: Colors.white.withOpacity(0.9),
                          fontWeight: FontWeight.w300,
                          shadows: [
                            BoxShadow(
                              color: Colors.white.withOpacity(0.6),
                              blurRadius: 5,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.category,
                        style: const TextStyle(
                          fontSize: 28,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          shadows: [
                            BoxShadow(
                              color: Colors.white,
                              blurRadius: 10,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: categoryWallpapers.isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: categoryWallpapers.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        mainAxisExtent: 270,
                      ),
                      itemBuilder: (context, index) {
                        final photo = categoryWallpapers[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    FullScreen(imgurl: photo.imgSrc),
                              ),
                            );
                          },
                          child: Hero(
                            tag: photo.imgSrc,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 6,
                                    offset: Offset(2, 4),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: Image.network(
                                  photo.imgSrc,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
