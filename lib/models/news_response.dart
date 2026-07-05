import 'package:news/models/category_response.dart';

class NewsResponse {
  final String? status;
  final int? totalResults;
  final List<News>? articles;
  String? code;
  String? message;

  NewsResponse({
    this.status,
    this.totalResults,
    this.articles,
    this.code,
    this.message,
  });

  factory NewsResponse.fromJson(Map<String, dynamic> json) {
    return NewsResponse(
      status: json['status'] as String?,
      totalResults: json['totalResults'] as int?,
      code: json['code'] as String?,
      message: json['message'] as String?,
      articles: (json['articles'] as List?)
          ?.map((e) => News.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class News {
  final Category? category;
  final String? author;
  final String? title;
  final String? description;
  final String? url;
  final String? urlToImage;
  final String? publishedAt;
  final String? content;

  News({
    this.category,
    this.author,
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      category: json['source'] != null
          ? Category.fromJson(json['source'] as Map<String, dynamic>)
          : null,
      author: json['author'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      url: json['url'] as String?,
      urlToImage: json['urlToImage'] as String?,
      publishedAt: json['publishedAt'] as String?,
      content: json['content'] as String?,
    );
  }
}
