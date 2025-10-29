import 'dart:developer';

import 'package:dio/dio.dart';

class ApiService {
  ApiService._();

  static final instance = ApiService._();

  Future<Dio> _dio() async {
    final dio = Dio(BaseOptions(baseUrl: 'https://rickandmortyapi.com/api', headers: {'Accept': 'application/json'}));

    return dio;
  }

  Future<dynamic> getCharacters({int page = 1}) async {
    try {
      final response = await (await _dio()).get('/character?page=$page');
      return response.data;
    } on DioException catch (e) {
      if ('$e'.toLowerCase().contains('connection') || '$e'.toLowerCase().contains('timeout')) {
        throw Exception('Please check your internet and try again');
      }
      throw Exception('An error occurred. Please try again');
    }
  }
}
