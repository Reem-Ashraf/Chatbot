class ErrorModel {
  ErrorModel({
    required this.message,
    required this.error,
    required this.statusCode,
  });

  final List<String> message;
  final String? error;
  final int? statusCode;

  factory ErrorModel.fromJson(Map<String, dynamic> json) {
    return ErrorModel(
      message: json["message"] == null
          ? []
          : List<String>.from(json["message"]!.map((x) => x)),
      error: json["error"],
      statusCode: json["statusCode"],
    );
  }
}
