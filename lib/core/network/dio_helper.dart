import 'package:dio/dio.dart';
import 'app_end_points.dart';

class DioHelper {
  static Dio? dio;


  static void initDio (){
    dio ??= Dio(
      BaseOptions(
        receiveDataWhenStatusError: true,
        baseUrl: AppEndPoints.baseUrl,
      )
    );
  }
}