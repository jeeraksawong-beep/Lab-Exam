import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiService {
  final Dio _dio = Dio();

  String get _apiKey => dotenv.env['GEMINI_API_KEY'] ?? '';

  Future<String> summarizeWithAI(String longText) async {
    try {
      final response = await _dio.post(
        'https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent?key=$_apiKey',
        data: {
          'contents': [
            {
              'parts': [
                {
                  'text': 'Please summarize the following text in Thai: $longText'
                }
              ]
            }
          ]
        },
      );

      if (response.statusCode == 200) {
        final data = response.data;
        return data['candidates'][0]['content']['parts'][0]['text'] ?? 'ไม่สามารถสรุปได้';
      } else {
        return 'เกิดข้อผิดพลาดในการเรียก API';
      }
    } catch (e) {
      return 'เกิดข้อผิดพลาด: $e';
    }
  }
}