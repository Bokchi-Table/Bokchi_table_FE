import 'package:dio/dio.dart';
import 'api_client.dart';

class UserService {
  final _dio = ApiClient().dio;

  Future<SignupResult> signup({
    required String email,
    required String password,
    String? phone,
  }) async {
    try {
      final res = await _dio.post(
        '/api/users/signup',
        data: {
          'email': email,
          'password': password,
          'phone': phone,
        },
      );

      if (res.statusCode == 201) {
        return SignupResult.ok(res.data as Map<String, dynamic>);
      }

      // 의미 있는 메시지 매핑
      String msg = '오류가 발생했어요';
      final data = res.data;
      if (data is Map && data['error'] is String) {
        msg = data['error'] as String;
      } else {
        switch (res.statusCode) {
          case 400: msg = '입력값을 다시 확인해 주세요.'; break;
          case 409: msg = '이미 가입된 이메일/휴대폰이에요.'; break;
          case 500: msg = '서버 오류입니다. 잠시 후 다시 시도해 주세요.'; break;
          default:  msg = '네트워크/서버 오류(${res.statusCode})';
        }
      }
      return SignupResult.err(msg);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError) {
        return SignupResult.err('서버에 연결할 수 없어요. (연결 거부)');
      }
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        return SignupResult.err('서버 응답이 지연되고 있어요. 잠시 후 다시 시도해 주세요.');
      }
      return SignupResult.err('네트워크 오류: ${e.message}');
    } catch (_) {
      return SignupResult.err('알 수 없는 오류가 발생했어요.');
    }
  }
}

class SignupResult {
  final bool success;
  final Map<String, dynamic>? data;
  final String? error;
  SignupResult.ok(this.data) : success = true, error = null;
  SignupResult.err(this.error) : success = false, data = null;
}