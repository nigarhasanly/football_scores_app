import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:hive/hive.dart';

class CacheInterceptor extends Interceptor {
  final Box cacheBox;

  CacheInterceptor(this.cacheBox);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (options.method != 'GET') {
      return handler.next(options);
    }

    final cacheKey = '${options.uri}';
    final cachedData = cacheBox.get(cacheKey);

    if (cachedData != null) {
      final cacheMap = json.decode(cachedData);
      final cacheTime = DateTime.parse(cacheMap['timestamp']);
      final duration = _getCacheDurationForEndpoint(options.path);

      if (DateTime.now().difference(cacheTime) < duration) {
        return handler.resolve(
          Response(
            requestOptions: options,
            data: cacheMap['data'],
            statusCode: 200,
          ),
        );
      }
    }
    
    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (response.requestOptions.method == 'GET' && response.statusCode == 200) {
      final cacheKey = '${response.requestOptions.uri}';
      final cacheData = {
        'timestamp': DateTime.now().toIso8601String(),
        'data': response.data,
      };
      cacheBox.put(cacheKey, json.encode(cacheData));
    }
    return handler.next(response);
  }

  Duration _getCacheDurationForEndpoint(String path) {
    if (path.contains('/standings')) {
      return const Duration(minutes: 15);
    } else if (path.contains('/matches')) {
      return const Duration(minutes: 1);
    } else if (path.contains('/competitions')) {
      return const Duration(hours: 1);
    }
    return const Duration(minutes: 5); 
  }
}
