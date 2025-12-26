import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

class ErrorInterceptor extends Interceptor {
  final Logger _logger;

  ErrorInterceptor(this._logger);

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Log the error
    _logger.e(
      'API Error: ${err.requestOptions.method} ${err.requestOptions.path}',
      error: err.message,
      stackTrace: err.stackTrace,
    );

    // Handle specific status codes
    final statusCode = err.response?.statusCode;

    switch (statusCode) {
      case 400:
        _logger.w('Bad Request - Invalid data sent to server');
        break;
      case 401:
        _logger.w('Unauthorized - Token expired or invalid');
        break;
      case 403:
        _logger.w('Forbidden - Access denied');
        break;
      case 404:
        _logger.w('Not Found - Resource does not exist');
        break;
      case 409:
        _logger.w('Conflict - Resource already exists or conflict occurred');
        break;
      case 422:
        _logger.w('Unprocessable Entity - Validation failed');
        break;
      case 429:
        _logger.w('Too Many Requests - Rate limit exceeded');
        break;
      case 500:
        _logger.e('Internal Server Error');
        break;
      case 502:
        _logger.e('Bad Gateway - Server error');
        break;
      case 503:
        _logger.e('Service Unavailable - Server temporarily down');
        break;
      default:
        if (statusCode != null) {
          _logger.e('HTTP Error $statusCode');
        } else {
          _logger.e('Network Error - No response from server');
        }
    }

    // Pass the error to the next handler
    handler.next(err);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // Log successful responses in debug mode
    _logger.d(
      'API Success: ${response.requestOptions.method} ${response.requestOptions.path} - ${response.statusCode}',
    );

    handler.next(response);
  }
}
