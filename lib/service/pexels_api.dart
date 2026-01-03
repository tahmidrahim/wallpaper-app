import 'dart:convert';
import 'package:http/http.dart' as http;

class PexelsApi {
  static const String apiKey =
      "DhADbL587I9P8TBSvT8DHN0wDoOnzhbgfK7HDbgk4sup3VSOhrmevtvH";
  static const String baseUrl = "https://api.pexels.com/v1";

  // Fetch wallpapers by search query
  static Future<List<String>> fetchWallpapers({
    String query = "nature",
    int perPage = 30,
  }) async {
    final url = Uri.parse("$baseUrl/search?query=$query&per_page=$perPage");
    final response = await http.get(url, headers: {"Authorization": apiKey});

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List photos = data['photos'];
      // Return list of wallpaper URLs
      return photos
          .map<String>((photo) => photo['src']['portrait'] as String)
          .toList();
    } else {
      throw Exception("Failed to load wallpapers");
    }
  }
}
