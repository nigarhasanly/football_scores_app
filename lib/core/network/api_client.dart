import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive/hive.dart';
import 'cache_interceptor.dart';

class ApiClient {
  final Dio dio;

  ApiClient({required Box cacheBox}) : dio = Dio() {
    dio.options.baseUrl = 'https://api.football-data.org/v4';
    dio.options.headers = {
      'X-Auth-Token': dotenv.env['FOOTBALL_DATA_API_KEY'] ?? '',
    };
    
    dio.interceptors.add(CacheInterceptor(cacheBox));
  }

  Future<Response> get(String path, {Map<String, dynamic>? queryParameters}) async {
    return dio.get(path, queryParameters: queryParameters);
  }
}
