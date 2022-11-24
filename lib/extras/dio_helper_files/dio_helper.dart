

import 'dart:convert';
import 'dart:developer';


import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'contants.dart';


class DioHelper {
  static  final String _url = AppConstants().BASE_URL;
  static late Dio _dio;

  static init() {
    _dio = Dio(
      BaseOptions(
        baseUrl: _url,
        // connectTimeout: 50 * 1000,
        // receiveTimeout: 50 * 1000,
        receiveDataWhenStatusError: true,
      ),
    );
  }

  /*
/////GET Data
*/
  static Future<Response> apiGet({
    required String endPoint,
    String accessToken = '',
    Map<String, String>? headers,
    Map<String, dynamic>? body,
    Map<String, dynamic>? query,
  }) async {
    endPoint = '$_url$endPoint';
    print(endPoint);


    _dio.options.headers = headers ??
        {
          'Content-Type': 'application/json; charset=UTF-8',
          'Authorization': 'Bearer $accessToken'
        };

    return await _dio.get(endPoint, queryParameters: query);
  }



/*
/////POST Data
*/
  static Future<Response> apiPost({
    required String endPoint,
    String accessToken = '',
    String contentType:"application/json; charset=UTF-8",
    Map<String, String>? headers,
    dynamic body,
    Map<String, dynamic>? query,
    Function(int uploading, int size)? onSendProgress,
  }) async {
    // endPoint = '$_url$endPoint';
    if (kDebugMode) {
      print("end point:$endPoint");
    }

    try{
      log("$endPoint s Body:${json.encode(body)}");

    }catch(e){

      //
    }

    // accessToken=accessToken.replaceAll("e", "t");

    //log(accessToken);
    _dio.options.headers = headers ??
        {
          'Content-Type': contentType,
          if (accessToken.isNotEmpty) 'Authorization': 'Bearer $accessToken'
        };

    if(contentType=="multipart/form-data"){

      body=FormData.fromMap(body!);

    }else{


    }




    try{

      return  await _dio.post(endPoint, queryParameters: query, data: body,  onSendProgress: onSendProgress);

    } on DioError catch (e) {
      //print("cli:$e");
      if (e.response != null) {
        print(e.response!.data);


        if(e.response!.statusCode==401){


      //    EasyLoading.showToast("Login expired. Kindly re-login");

        }

        return Response(requestOptions: RequestOptions(path: 'Nothing Found'),
            statusCode: e.response!.statusCode, data:e.response!.data );
      }

      // Fluttertoast.showToast(msg: "Kindly check your network",
      //     toastLength: Toast.LENGTH_LONG,
      //     timeInSecForIosWeb: 12);

      return Response(requestOptions: RequestOptions(path: 'Nothing Found'),
          statusCode: 500);
    }catch (e) {
      return Response(requestOptions: RequestOptions(path: 'Nothing Found'),
          statusCode: 500);
    }




    return await _dio.post(endPoint,
        queryParameters: query, data: body, onSendProgress: onSendProgress);


  }

  /*
/////Put Data
*/

  static Future<Response> apiPut({
    required String endPoint,
    String accessToken = '',
    Map<String, String>? headers,
    dynamic body,
    Map<String, dynamic>? query,
  }) async {
    // endPoint = '$_url$endPoint';
    // print(endPoint);
    _dio.options.headers = headers ??
        {
          'Content-Type': 'application/json; charset=UTF-8',
          'Authorization': 'Bearer $accessToken'
        };
    // addInterceptors(_dio, accessToken);
    return await _dio.put(endPoint, queryParameters: query, data: body);
  }

/*
/////Patch Data
*/
  static Future<Response> apiPatch({
    required String endPoint,
    String accessToken = '',
    Map<String, String>? headers,
    Map<String, dynamic>? body,
    Map<String, dynamic>? query,
  }) async {
    endPoint = '$_url$endPoint';
    // print(endPoint);
    _dio.options.headers = headers ??
        {
          'Content-Type': 'application/json; charset=UTF-8',
          'Authorization': 'Bearer $accessToken'
        };
    // addInterceptors(_dio, accessToken);
    return await _dio.patch(endPoint, queryParameters: query, data: body);
  }

/*
/////Delete Data
*/
  static Future<Response> apiDelete({
    required String endPoint,
    String accessToken = '',
    Map<String, String>? headers,
    Map<String, dynamic>? body,
    Map<String, dynamic>? query,
  }) async {
    endPoint = '$_url$endPoint';
    // print(endPoint);
    _dio.options.headers = headers ??
        {
          'Content-Type': 'application/json; charset=UTF-8',
          'Authorization': 'Bearer $accessToken'
        };
    // addInterceptors(_dio, accessToken);
    return await _dio.delete(endPoint, queryParameters: query, data: body);
  }

  //Authentication
  static Future<Response> apiAuthenticationPost({
    required String endPoint,
    String accessToken = '',
    Map<String, String>? headers,
    Map<String, dynamic>? body,
    Map<String, dynamic>? query,
  }) async {
    endPoint = '${AppConstants().BASE_URL}$endPoint';
    print(endPoint);

    _dio.options.headers = headers ??
        {
          'Content-Type': 'application/x-www-form-urlencoded',
          if (accessToken.isNotEmpty) 'Authorization': 'Bearer $accessToken'
        };
    // addInterceptors(_dio, accessToken);

    try{

      return  await _dio.post(endPoint, queryParameters: query, data: body);

    } on DioError catch (e) {
      //print("cli:$e");
      if (e.response != null) {
        print(e.response!.data);

        return Response(requestOptions: RequestOptions(path: 'Nothing Found'),
            statusCode: e.response!.statusCode, data:e.response!.data );
      }

      // Fluttertoast.showToast(msg: "Kindly check your network",
      //     toastLength: Toast.LENGTH_LONG,
      //     timeInSecForIosWeb: 12);

      return Response(requestOptions: RequestOptions(path: 'Nothing Found'),
          statusCode: 500);
    }catch (e) {
      return Response(requestOptions: RequestOptions(path: 'Nothing Found'),
          statusCode: 500);
    }


    // return await _dio.post(endPoint, queryParameters: query, data: body);
  }


}