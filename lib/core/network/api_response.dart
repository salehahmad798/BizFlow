class ApiResponse<T> {
  final T? data;
  final String? message;
  final int statusCode;
  final bool success;

  const ApiResponse({
    this.data,
    this.message,
    required this.statusCode,
    required this.success,
  });

  factory ApiResponse.success(T data, {int statusCode = 200, String? message}) {
    return ApiResponse(
      data: data,
      message: message,
      statusCode: statusCode,
      success: true,
    );
  }

  factory ApiResponse.failure({
    required int statusCode,
    required String message,
  }) {
    return ApiResponse(
      message: message,
      statusCode: statusCode,
      success: false,
    );
  }
}
