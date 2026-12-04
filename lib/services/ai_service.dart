import 'dart:convert';

import 'package:http/http.dart' as http;

class GeminiService {
  final String apiKey;
  final String model;

  GeminiService({required this.apiKey, required this.model});

  Future<Map<String, dynamic>> generateResponse({
    required String prompt,
    required String userInput,
    required Map<String, dynamic> schema,
  }) async {
    final url = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/'
      'models/$model:generateContent',
    );

    final response = await http.post(
      url,
      headers: {'Content-Type': "application/json", "x-goog-api-key": apiKey},
      body: jsonEncode({
        'contents': [
          {
            'parts': [
              {'text': "$prompt\n\nUser Input: $userInput"},
            ],
          },
        ],
        'generationConfig': {
          'responseMimeType': "application/json",
          "responseSchema": schema,
        },
      }),
    );

    if (response.statusCode != 200) {
      throw Exception(response.body);
    }

    final data = jsonDecode(response.body);
    final text = data['candidates'][0]['content']['parts'][0]['text'];

    return jsonDecode(text);
  }
}
