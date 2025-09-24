import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:wallpaperapp/model/photosModel.dart';

class apiOperations {
  static List<Photosmodel> trendingWallpapers = [];
  static List<Photosmodel> searchWallpapersList = [];
  static const String apiKey =
      "hEqKxWroeR7EQUI4E8HigphrnM99FcygFX9qrw0kyRcTYfAwr3QjjqDL"; // API Key

  // Fetch Trending
  static Future<List<Photosmodel>> geTrendingWallpapers() async {
    List<Photosmodel> wallpapers = []; // Properly initialized local list

    final response = await http.get(
      Uri.parse("https://api.pexels.com/v1/curated"),
      headers: {
        "Authorization": apiKey,
      },
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = jsonDecode(response.body);
      List photos = jsonData['photos'];
      for (var element in photos) {
        wallpapers.add(Photosmodel.fromAPI2App(element));
      }
    } else {
      debugPrint('Failed to fetch trending wallpapers: ${response.statusCode}');
      throw Exception("Failed to load wallpapers: ${response.statusCode}");
    }

    trendingWallpapers = wallpapers; // Assign to static variable if needed
    return wallpapers;
  }

  // Fetch Search Wallpapers
  static Future<List<Photosmodel>> searchWallpapers(String query) async {
    List<Photosmodel> wallpapers = []; // Properly initialized local list

    final response = await http.get(
      Uri.parse(
          "https://api.pexels.com/v1/search?query=$query&per_page=30&page=1"),
      headers: {
        "Authorization": apiKey, // API Key here as well
      },
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = jsonDecode(response.body);
      List photos = jsonData['photos'];
      for (var element in photos) {
        wallpapers.add(Photosmodel.fromAPI2App(element));
      }
    } else {
      debugPrint('Failed to fetch search wallpapers: ${response.statusCode}');
      throw Exception(
          "Failed to load search wallpapers: ${response.statusCode}");
    }

    searchWallpapersList = wallpapers;
    return searchWallpapersList;
  }
}
