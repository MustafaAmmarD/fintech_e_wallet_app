/// ============================================================
/// ApiException — Custom Exception for API Errors
/// ============================================================
/// Converts Dio errors into user-friendly messages.
///
/// WHY: Instead of showing raw error responses to the user,
/// we convert them into meaningful messages. The UI layer
/// only needs to display `exception.message`.
/// ============================================================

import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic data;

  ApiException({required this.message, this.statusCode, this.data});

  /// Create from a Dio error response body
  factory ApiException.fromResponse(int? statusCode, dynamic data) {
    String message;

    switch (statusCode) {
      case 400:
        message = _extractMessage(data) ?? 'طلب غير صحيح';
        break;
      case 401:
        message = 'انتهت صلاحية الجلسة. الرجاء تسجيل الدخول مرة أخرى';
        break;
      case 403:
        message = _extractMessage(data) ?? 'ليس لديك صلاحية للقيام بهذا الإجراء';
        break;
      case 404:
        message = 'لم يتم العثور على البيانات المطلوبة';
        break;
      case 409:
        message = _extractMessage(data) ?? 'تعارض في البيانات';
        break;
      case 422:
        message = _extractMessage(data) ?? 'بيانات غير صحيحة';
        break;
      case 429:
        message = 'عدد كبير من الطلبات. الرجاء المحاولة لاحقاً';
        break;
      case 500:
        message = 'خطأ في الخادم. الرجاء المحاولة لاحقاً';
        break;
      default:
        message = 'حدث خطأ غير متوقع';
    }

    return ApiException(message: message, statusCode: statusCode, data: data);
  }

  /// Create from a network/connection error
  factory ApiException.noInternet() {
    return ApiException(
      message: 'لا يوجد اتصال بالإنترنت. تحقق من الاتصال وحاول مرة أخرى',
    );
  }

  /// Create from a timeout error (common with Render cold-start)
  factory ApiException.timeout() {
    return ApiException(
      message: 'انتهت مهلة الاتصال. الخادم قد يكون في وضع السكون، حاول مرة أخرى',
    );
  }

  /// Create from a DioException centrally
  factory ApiException.fromDioError(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.sendTimeout) {
      return ApiException.timeout();
    } else if (e.type == DioExceptionType.connectionError) {
      return ApiException(
        message: 'تعذر الاتصال. تأكد من اتصالك بالإنترنت والخادم',
      );
    } else if (e.response != null) {
      return ApiException.fromResponse(e.response?.statusCode, e.response?.data);
    } else {
      return ApiException(message: 'خطأ في الشبكة: ${e.message}');
    }
  }

  /// Extract error message from response body
  static String? _extractMessage(dynamic data) {
    print('--- API ERROR DATA ---');
    print(data);
    print('----------------------');
    
    String? msg;
    if (data is Map<String, dynamic>) {
      // Try common error response formats
      msg = data['message'] as String? ??
          data['error'] as String? ??
          data['detail'] as String?;
    } else if (data is String) {
      msg = data;
    }
    
    if (msg != null && msg.trim().isEmpty) {
      return null;
    }
    return msg;
  }

  @override
  String toString() => 'ApiException: $message (statusCode: $statusCode)';
}
