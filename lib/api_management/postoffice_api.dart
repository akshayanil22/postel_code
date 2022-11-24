

import 'package:dio/dio.dart';
import 'package:pincode_cubit/extras/dio_helper_files/dio_helper.dart';

class PostOfficeManagement{

  static Future<Response> getPostofficeByPincode({required String pincode})async{


   return DioHelper.apiGet(endPoint: "/pincode/$pincode");




  }


  static Future<Response> getPostofficeByPlace({required String place})async{


    return DioHelper.apiGet(endPoint: "/postoffice/$place");


  }


}