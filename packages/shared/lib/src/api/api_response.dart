/// Generic API envelope for JSON endpoints.
class ApiResponse<T> {
  const ApiResponse({
    required this.ok,
    this.data,
    this.error,
  });

  final bool ok;
  final T? data;
  final String? error;

  factory ApiResponse.success(T data) => ApiResponse(ok: true, data: data);

  factory ApiResponse.failure(String message) =>
      ApiResponse(ok: false, error: message);

  Map<String, dynamic> toJson(Object? Function(T value)? encode) {
    return {
      'ok': ok,
      if (data != null && encode != null) 'data': encode(data as T),
      if (error != null) 'error': error,
    };
  }
}
