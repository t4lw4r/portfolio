import 'package:flutter/material.dart';
import 'package:wallpaperapp/views/screen/search.dart';

class SearchBar extends StatefulWidget {
  const SearchBar({super.key});

  @override
  State<SearchBar> createState() => _SearchBarState();
}

class _SearchBarState extends State<SearchBar> {
  TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: const Color.fromARGB(66, 135, 135, 135),
        border: Border.all(color: const Color.fromARGB(74, 0, 0, 0)),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _searchController,
              style: const TextStyle(
                  color: Colors.white), // White text while typing
              decoration: InputDecoration(
                hintText: "Search Wallpapers!",
                hintStyle:
                    const TextStyle(color: Colors.white60), // Lighter hint text
                errorBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                focusedErrorBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                border: InputBorder.none,
              ),
              onChanged: (_) => setState(() {}),
            ),
          ),
          if (_searchController
              .text.isNotEmpty) // Show clear button when text is present
            InkWell(
              onTap: () {
                _searchController.clear();
                setState(() {});
              },
              child: const Icon(Icons.clear,
                  color: Colors.white), // Clear button in white
            ),
          InkWell(
            onTap: () {
              if (_searchController.text.isNotEmpty) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        SearchScreen(query: _searchController.text),
                  ),
                );
              }
            },
            child: const Icon(Icons.search,
                color: Colors.white), // Search icon in white
          ),
        ],
      ),
    );
  }
}
