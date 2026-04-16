import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/article.dart';

class ApiService {
  Future<List<Article>> fetchArticles(int page) async {
    int limit = 10; // số bài mỗi lần load
    int offset = (page - 1) * limit; // 🔥 QUAN TRỌNG

    final response = await http.get(
      Uri.parse(
        'https://api.spaceflightnewsapi.net/v4/articles/?limit=$limit&offset=$offset',
      ),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List list = data['results'];

      return list.map((e) => Article.fromJson(e)).toList();
    } else {
      throw Exception('Lỗi API');
    }
  }
}
