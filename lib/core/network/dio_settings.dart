import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_pretty_dio_logger/flutter_pretty_dio_logger.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/core/constants/env/env.dart';

@module
abstract class DioSettings {
  DioSettings();

  /// Создание инстанса Dio с настройками
  // Dio _createDio() {
  //   final options = BaseOptions(
  //     baseUrl: Env.baseApiUrl,
  //     connectTimeout: const Duration(seconds: 35),
  //     receiveTimeout: const Duration(seconds: 35),
  //     followRedirects: false,
  //     validateStatus: (status) => status != null && status <= 500,
  //   );

  //   final dio = Dio(options);

  // Добавляем интерсепторы
  // dio.interceptors
  //   ..add(CustomInterceptor(dio: dio))
  //   ..add(SelectiveLoggerInterceptor());

  // Раскомментируйте если нужен Alice для дебага
  // if (chuck || kDebugMode) {
  //   dio.interceptors.add(
  //     Alice(
  //       navigatorKey: AppConstants.navigatorKey,
  //       showNotification: true,
  //       showInspectorOnShake: true,
  //       darkTheme: false,
  //     ).getDioInterceptor(),
  //   );
  // }

  // return dio;
  // }

  Dio dio() {
    final dio = Dio();

    dio.options.baseUrl = Env.baseApiUrl;

    dio.options.connectTimeout = const Duration(seconds: 50);

    // dio.interceptors.add(authInterceptor);

    if (kDebugMode) {
      dio.interceptors.add(
        PrettyDioLogger(
          error: true,
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          canShowLog: true,
          showCUrl: true,
        ),
      );
    }

    return dio;
  }
}
