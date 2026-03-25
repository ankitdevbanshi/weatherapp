

import 'package:dio/dio.dart';
import 'package:interviewapp/core/app_Strings.dart';

class DioClient {
  late Dio dio;

  DioClient.init(){
     dio = Dio(
        BaseOptions(
            baseUrl:'http://api.weatherapi.com/v1/',
                headers: {

        },
          queryParameters: {
              'key': AppStrings.weatherApiKey
          }
        )
    );
  }


}