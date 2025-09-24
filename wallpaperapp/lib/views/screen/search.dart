import 'package:flutter/material.dart';
import 'package:wallpaperapp/controller/apiOper.dart';
import 'package:wallpaperapp/model/photosModel.dart';
import 'package:wallpaperapp/views/screen/fullScreen.dart';
import 'package:wallpaperapp/views/widgets/CustomAppBar.dart';

class SearchScreen extends StatefulWidget {
  String query;
  SearchScreen({super.key, required this.query});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late List<Photosmodel> searchResults = [];
  late TextEditingController searchController;
  Color backButtonColor = Colors.white;

  @override
  void initState() {
    super.initState();
    searchController = TextEditingController(text: widget.query);
    _getSearchResults(widget.query);
  }

  void _getSearchResults(String query) async {
    searchResults = await apiOperations.searchWallpapers(query);
    setState(() {});
  }

  void _onSearchSubmitted(String value) {
    if (value.trim().isEmpty) return;
    widget.query = value.trim();
    _getSearchResults(widget.query); //  new results
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        centerTitle: true,
        elevation: 0.0,
        backgroundColor: Colors.black,
        title: RichText(
          text: TextSpan(
            text: 'Lumi',
            style: TextStyle(
              fontFamily: 'Roboto',
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: [
                Shadow(
                  blurRadius: 10.0,
                  color: Colors.white.withOpacity(0.6),
                  offset: Offset(0, 0),
                ),
              ],
            ),
            children: <TextSpan>[
              TextSpan(
                text: 'Wall',
                style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      blurRadius: 10.0,
                      color: Colors.white.withOpacity(0.6),
                      offset: Offset(0, 0),
                    ),
                  ],
                ),
              ),
            ],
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
              onPressed: () =>
                  Navigator.pop(context), // back to previous screen
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //  (no search)
            if (widget.query.isEmpty)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: TextField(
                  controller: searchController,
                  onSubmitted: _onSearchSubmitted,
                  decoration: InputDecoration(
                    hintText: 'Search wallpapers...',
                    hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
                    prefixIcon: Icon(Icons.search, color: Colors.white),
                    filled: true,
                    fillColor: Colors.black87,
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(30)),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  style: TextStyle(color: Colors.white),
                ),
              ),
            const SizedBox(height: 20),

            // Results heading
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Text(
                "Results for \"${widget.query}\"",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  shadows: [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.6),
                      blurRadius: 5,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Grid results
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: searchResults.isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: searchResults.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        mainAxisExtent: 270,
                      ),
                      itemBuilder: (context, index) {
                        final result = searchResults[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    FullScreen(imgurl: result.imgSrc),
                              ),
                            );
                          },
                          child: Hero(
                            tag: result.imgSrc,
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
                                  result.imgSrc,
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
