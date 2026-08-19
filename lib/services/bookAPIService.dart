import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/trending_books.dart';

class BookApiService {
  static const String baseUrl = 'https://openlibrary.org';

  Future<List<TrendingBook>> getTrendingBooks({String period = 'daily'}) async {
    final url = Uri.parse('$baseUrl/trending/$period.json');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List works = data['works'] ?? [];
      return works.map((item) => TrendingBook.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load trending books');
    }
  }
}