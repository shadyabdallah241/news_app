import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news/api/api_constants.dart';
import 'package:news/api/end_points.dart';
import 'package:news/models/category_response.dart';
import 'package:news/models/news_response.dart';

class ApiManager {
  static Future<CategoryResponse> getNewsCategory(String category) async {
    Uri url = Uri.https(ApiConstants.baseUrl, EndPoints.sourceApi, {
      "apiKey": ApiConstants.apiKey,
      "category": category,
    });
    try {
      var response = await http.get(url);
      var responseBody = response.body;
      var json = jsonDecode(responseBody);
      return CategoryResponse.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }

  static Future<NewsResponse> getNewsSource(String sourceId) async {
    Uri url = Uri.https(ApiConstants.baseUrl, EndPoints.newsApi, {
      "apiKey": ApiConstants.apiKey,
      "sources": sourceId,
    });
    try {
      var response = await http.get(url);
      var responseBody = response.body;
      var json = jsonDecode(responseBody);
      return NewsResponse.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }
}
