import 'package:dio/dio.dart';
import '../../core/constants.dart';

class ApiProvider {
  final Dio dio;

  ApiProvider()
      : dio = Dio(BaseOptions(baseUrl: Constants.baseUrl, queryParameters: {
          'api_key': Constants.apiKey,
          'language': 'es-ES' 
        })) {
    dio.interceptors.add(InterceptorsWrapper(
      onError: (e, handler) {
        handler.next(e);
      },
    ));
  }

  Future<Response> get(String path, {Map<String, dynamic>? params}) async {
    try {
      final response = await dio.get(path, queryParameters: params);
      return response;
    } on DioError catch (e) {
      throw e;
    }
  }
}