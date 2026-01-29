import 'package:chatbot/core/api/end_points.dart';
import 'package:dio/dio.dart';

class ApiInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    options.headers["Content-Type"] = "application/json";
    options.headers["anthropic-version"] = EndPoints.anthropicVersion;
    options.headers["x-api-key"] = EndPoints.apiKey;

    super.onRequest(options, handler);
  }
}
