import 'package:ethub/core/services/api_service.dart';
import 'package:ethub/core/services/log_service.dart';

class SupportRepository {
  final ApiService apiService = ApiService();

  Future<Map<String, dynamic>> getThread() async {
    final response = await apiService.dio.get("/support/threads/messages/");
    LogService.i("Get Thread Data: ${response.data}");
    return response.data;
  }

  Future<Map<String, dynamic>> createThread({
    required String category,
    required String body,
    int? attachmentId,
  }) async {
    final data = {
      "category": category,
      "body": body,
      if (attachmentId != null) "attachment_id": attachmentId,
    };

    LogService.i("CreateThread Request : $data");

    final response = await apiService.dio.post(
      "/support/threads/create/",
      data: data,
    );

    LogService.i("CreateThread Response → ${response.data}");

    return response.data;
  }


  Future<Map<String, dynamic>> sendMessage({
    required int threadId,
    required String body,
    int? attachmentId,
  }) async {
    final data = {
      "body": body,
      if (attachmentId != null) "attachment_id": attachmentId,
    };

    LogService.i("SendMessage Request → threadId: $threadId, data: $data");

    final response = await apiService.dio.post(
      '/support/threads/${threadId.toString()}/messages/send/',
      data: data,
    );

    LogService.i("SendMessage Response → ${response.data}");

    return response.data;
  }

}