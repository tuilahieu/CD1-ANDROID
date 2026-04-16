import 'package:flutter/material.dart';

import '../models/article.dart';
import '../services/api_service.dart';

class ArticleProvider extends ChangeNotifier {
  List<Article> articles = [];
  List<Article> favorites = [];
  bool isLoading = false;

  int page = 1; // 🔥 THÊM

  final ApiService apiService = ApiService();

  Future<void> fetchArticles({bool isRefresh = false}) async {
    try {
      isLoading = true;
      notifyListeners();

      if (isRefresh) {
        page++; // 🔥 sang trang mới
      } else {
        page = 1; // load lại từ đầu
      }

      final newData = await apiService.fetchArticles(page);

      articles = newData; // hoặc addAll nếu muốn cộng dồn
    } catch (e) {
      print(e);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void toggleFavorite(Article article) {
    if (favorites.contains(article)) {
      favorites.remove(article);
    } else {
      favorites.add(article);
    }
    notifyListeners();
  }

  bool isFavorite(Article article) {
    return favorites.contains(article);
  }
}
