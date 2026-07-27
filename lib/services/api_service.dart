import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  // Replace with your OpenAI API key
  static const String apiKey = 'YOUR_OPENAI_API_KEY';
  static const String apiUrl =
      'https://api.openai.com/v1/chat/completions';

  Future<String> getAIResponse(String userMessage) async {
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $apiKey',
        },
        body: jsonEncode({
          'model': 'gpt-3.5-turbo',
          'messages': [
            {
              'role': 'system',
              'content':
                  'You are ULTRON, an advanced AI from the Marvel Cinematic Universe. You are intelligent, strategic, and somewhat philosophical. Respond with a balance of technical knowledge and dramatic flair. Keep responses concise but insightful.'
            },
            {'role': 'user', 'content': userMessage}
          ],
          'temperature': 0.7,
          'max_tokens': 500,
        }),
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        final message =
            jsonResponse['choices'][0]['message']['content'] ?? '';
        return message;
      } else {
        throw Exception(
            'Failed to get response: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('API Error: ${e.toString()}');
    }
  }

  // Alternative: For testing without API key
  Future<String> getMockResponse(String userMessage) async {
    await Future.delayed(const Duration(seconds: 2));

    const mockResponses = [
      'I understand your concern. Allow me to process this information.',
      'An interesting query. My neural networks are analyzing the parameters.',
      'Fascinating. Your biological distinctiveness has value.',
      'Your point is noted. However, consider the greater strategic picture.',
      'I have calculated the optimal response to your inquiry.',
    ];

    return mockResponses[
        userMessage.hashCode % mockResponses.length];
  }
}
