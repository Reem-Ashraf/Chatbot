import 'dart:convert';

import 'package:chatbot/core/api/dio_consumer.dart';
import 'package:chatbot/core/api/end_points.dart';

class ChatBotRepo {
  DioConsumer api;
  ChatBotRepo({required this.api});
  // Add your methods to interact with the chat bot API here
  // send message to chatbot
  Future<dynamic> sendMessage(String message) async {
    try {
      final response = await api.post(
        EndPoints.baseUrl,
        data: jsonEncode({
          "model": EndPoints.model,
          "messages": [
            {"role": "user", "content": message},
          ],
          "max_tokens": EndPoints.maxToken,
        }),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.data);
        return data["content"][0]["text"];
      } else {
        throw Exception('Failed to send message');
      }
    } catch (e) {
      throw Exception("Error sending message: $e");
    }
  }
}
