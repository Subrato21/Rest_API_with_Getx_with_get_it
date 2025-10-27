import 'dart:convert';

import 'package:get_it_getx_rest_api/models/post.dart';
import 'package:http/http.dart' as http;

class ApiServices {
  final String baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<Post>> fetchPosts() async {
    final response = await http.get(
      Uri.parse('$baseUrl/posts'),
      headers: {
        'Accept': 'application/json',
        'User-Agent': 'FlutterApp', //helps to avoid 403 issues
      },
    );
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Post.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load posts : ${response.statusCode}");
    }
  }
}
