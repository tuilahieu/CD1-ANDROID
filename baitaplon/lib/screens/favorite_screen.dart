import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/article_provider.dart';
import 'detail_screen.dart';

class FavoriteScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ArticleProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Yêu thích")),
      body: provider.favorites.isEmpty
          ? Center(child: Text("Chưa có bài yêu thích"))
          : ListView.builder(
              itemCount: provider.favorites.length,
              itemBuilder: (context, index) {
                final article = provider.favorites[index];

                return ListTile(
                  leading: Image.network(
                    article.image,
                    width: 60,
                    fit: BoxFit.cover,
                  ),
                  title: Text(article.title),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => DetailScreen(article)),
                    );
                  },
                );
              },
            ),
    );
  }
}
