import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/analysis_result.dart';

class HoaxApiService {
  final String baseUrl = "http://localhost:8000";

  Future<AnalysisResult> analyzeTextOrUrl(String input) async {
    final response = await http.post(
      Uri.parse('$baseUrl/analyze'),
      headers: {'Content-Type': 'application/x-www-form-urlencoded'},
      body: {'text_or_url': input},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return AnalysisResult.fromJson(data);
    } else {
      throw Exception(
          'Gagal menganalisis: HTTP ${response.statusCode}\n${response.body}');
    }
  }
}
