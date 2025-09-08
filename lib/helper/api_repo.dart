import 'dart:io';
import 'package:dio/dio.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/views/widgets/extention/object_extension.dart';
import 'package:driver/views/widgets/show_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' as getx;

class ApiRepo {
  /*
***************************** TimeOut ***********************************
    sendTimeout: const Duration(milliseconds:300000),
    receiveTimeout: const Duration(milliseconds:300000),
     connectTimeout: const Duration(milliseconds: 300000),

************************ For Error Response *****************************
    receiveDataWhenStatusError: true,

***************************** Headers ***********************************
    HttpHeaders.authorizationHeader : "Bearer $token"
    HttpHeaders.contentTypeHeader : "application/json"
    HttpHeaders.acceptEncodingHeader: "*"
*/

  // Dio Initialization
  Dio dio = Dio();

  // Set BaseOption for Api Request
  Future<void> dioOption({required Map<String, dynamic> headers}) async {
    try {
      dio.options = BaseOptions(
          connectTimeout: const Duration(seconds: 60),
          sendTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
          receiveDataWhenStatusError: true,
          headers: headers);
    } catch (e) {
      "Error $e".printLog;
    }
  }

  // ======================================================================
  //POST REQUEST
  // Getting four parameters
  // context => use for loader and navigation
  // screen =>  router name
  // url => url of the api
  // Map data => json data for api

  postRequest(String url, Map<String, dynamic> data,
      {String? bearerToken}) async {
    debugPrint(
        "Post Request=====================>>> \n URl : $url \n Sending data : $data");

    // Get the bearer token which we have stored in sharedPreferences before
    // String? bearerToken = await LocalDb.getBearerToken;
    debugPrint("Bearer token=====================>>>\n Token:$bearerToken");

    // Convert json (Map) to form data
    var formData = FormData.fromMap(data);

    // calling dioOption method to set base options
    await dioOption(headers: {
      if (bearerToken != null)
        HttpHeaders.authorizationHeader: "Bearer $bearerToken",
      HttpHeaders.contentTypeHeader: "application/x-www-form-urlencoded",
    });

    try {
      // Calling Api
      final response = await dio.post(url, data: formData);

      // return response back
      return response;
    } on DioException catch (exception) {
      if (exception.response!.statusCode == 422) {
        showToast(
          exception.response!.data['message'],
          isError: 1,
        );
      } else if (exception.response!.statusCode == 401) {
        showToast(
          exception.response!.data['message'],
          isError: 1,
        );
      } else if (exception.response!.statusCode == 404) {
        showToast(
          Constants.error404NotFound,
          isError: 1,
        );
      } else if (exception.response!.statusCode == 500) {
        showToast(
          exception.response!.data['message'],
          isError: 1,
        );
      } else if (exception.type == DioExceptionType.receiveTimeout) {
        showToast(
          Constants.connectionTimeOutError.tr,
          isError: 1,
        );
      } else if (exception.error is SocketException) {
        showToast(
          Constants.internetConnectionMessage.tr,
          isError: 1,
        );
      } else {
        showToast(
          '${exception.response!.data['message']}',
          isError: 1,
        );
      }
      // If Exception Occur calling dioError method to Handle the Exception
      return dioError(exception);
    }
  }

  // ======================================================================
  // GET REQUEST
  getRequest(String url, {String? bearerToken}) async {
    debugPrint("Get Request=====================>>> \n URl : $url");

    // Get the bearer token which we have stored in sharedPreferences before
    // String? bearerToken = await LocalDb.getBearerToken;
    debugPrint("Bearer token=====================>>>\n Token:$bearerToken");

    // calling dioOption method to set base options
    await dioOption(headers: {
      if (bearerToken != null)
        HttpHeaders.authorizationHeader: "Bearer $bearerToken",
      HttpHeaders.contentTypeHeader: "application/json",
      HttpHeaders.acceptHeader: "application/json"
    });

    try {
      // Calling Api
      final response = await dio.get(url);

      // return response back
      return response;
    } on DioException catch (exception) {
      if (exception.response!.statusCode == 422) {
        showToast(exception.response!.data['message']);
      } else if (exception.response!.statusCode == 401) {
        showToast(
          exception.response!.data['message'],
          isError: 1,
        );
      } else if (exception.response!.statusCode == 404) {
        showToast(
          Constants.error404NotFound,
          isError: 1,
        );
      } else if (exception.type == DioExceptionType.receiveTimeout) {
        showToast(
          Constants.connectionTimeOutError.tr,
          isError: 1,
        );
      } else if (exception.error is SocketException) {
        showToast(
          Constants.internetConnectionMessage.tr,
          isError: 1,
        );
      } else {
        showToast('${exception.response!.data['message']}');
      }
      //If Exception Occur calling dioError method to Handle the Exception
      return dioError(exception);
    }
  }

  // ======================================================================
  // PUT REQUEST
  putRequest(String url, Map<String, dynamic> data) async {
    debugPrint(
        "Put Request=====================>>> \n URl : $url \n Sending data : $data");

    // Get the bearer token which we have stored in sharedPreferences before
    // String? bearerToken = await LocalDb.getBearerToken;
    String? bearerToken = '';
    debugPrint("Bearer token=====================>>>\n Token:$bearerToken");

    // calling dioOption method to set base options
    await dioOption(headers: {
      HttpHeaders.authorizationHeader: "Bearer $bearerToken",
      HttpHeaders.contentTypeHeader: "application/json",
      HttpHeaders.acceptEncodingHeader: "*"
    });

    try {
      // Calling Api
      final response = await dio.put(url, queryParameters: data);
      // return response back
      return response;
    } on DioException catch (exception) {
      // If Exception Occur calling dioError method to Handle the Exception
      return dioError(exception);
    }
  }

  // ======================================================================
  // DELETE REQUEST
  deleteRequest(String url, Map<String, dynamic> data,
      {String? bearerToken}) async {
    debugPrint(
        "Delete Request=====================>>> \n URl : $url \n Sending data : $data");

    // Get the bearer token which we have stored in sharedPreferences before
    // String? bearerToken = await LocalDb.getBearerToken;
    // debugPrint("Bearer token=====================>>>\n Token:$bearerToken");

    // calling dioOption method to set base options
    await dioOption(headers: {
      HttpHeaders.authorizationHeader: "Bearer $bearerToken",
      HttpHeaders.contentTypeHeader: "application/json",
      HttpHeaders.acceptEncodingHeader: "*"
    });

    try {
      // Calling Api
      final response = await dio.delete(url, queryParameters: data);

      // return response back
      return response;
    } on DioException catch (exception) {
      // If Exception Occur calling dioError method to Handle the Exception
      return dioError(exception);
    }
  }

  // ======================================================================
  // POST MULTIPART REQUEST
  //POST MULTIPART REQUEST
  //When we are uploading Media  like (image,file,video,audio,etc)
  //then we are using multipart request

  multipartRequest(String url, Map<String, dynamic> data,
      {String? bearerToken}) async {
    debugPrint(
        "Multipart Request=====================>>> \n URl : $url \n Sending data : $data");

    // Get the bearer token which we have stored in sharedPreferences before
    // String? bearerToken = await LocalDb.getBearerToken;
    debugPrint("Bearer token=====================>>>\n Token:$bearerToken");

    // Convert json (Map) to form data
    var formData = FormData.fromMap(data);

    // calling dioOption method to set base options
    await dioOption(headers: {
      HttpHeaders.authorizationHeader: "Bearer $bearerToken",
      HttpHeaders.contentTypeHeader: "application/json",
      HttpHeaders.acceptHeader: "application/json"
    });

    try {
      // Calling Api
      final response = await dio.post(url, data: formData);

      // return response back
      return response;
    } on DioException catch (exception) {
      if (exception.response!.statusCode == 422) {
        showToast(exception.response!.data['message']);
      } else if (exception.response!.statusCode == 401) {
        showToast(
          exception.response!.data['message'],
          isError: 1,
        );
      } else if (exception.response!.statusCode == 404) {
        showToast(
          Constants.error404NotFound,
          isError: 1,
        );
      } else if (exception.type == DioExceptionType.receiveTimeout) {
        showToast(
          Constants.connectionTimeOutError.tr,
          isError: 1,
        );
      } else if (exception.error is SocketException) {
        showToast(
          Constants.internetConnectionMessage.tr,
          isError: 1,
        );
      } else {
        showToast('${exception.response!.data['message']}');
      }
      // If Exception Occur calling dioError method to Handle the Exception
      return dioError(exception);
    }
  }

  // ======================================================================
  // DOWNLOAD REQUEST
  downloadRequest(BuildContext navigatorContext, String screen, String url,
      String savePath) async {
    debugPrint("Download Request=====================>>> \n URl : $url");

    // Get the bearer token which we have stored in sharedPreferences before
    // String? bearerToken = await LocalDb.getBearerToken;
    String? bearerToken = "";
    debugPrint("Bearer token=====================>>>\n Token:$bearerToken");

    // calling dioOption method to set base options
    await dioOption(headers: {
      HttpHeaders.authorizationHeader: "Bearer $bearerToken",
      HttpHeaders.contentTypeHeader: "application/json",
      HttpHeaders.acceptEncodingHeader: "*"
    });

    int? percentage;
    try {
      // Calling Api
      final response = await Dio().download(
        url,
        savePath,
        onReceiveProgress: (rec, total) {
          // set progress to percentage variable
          percentage = ((rec / total) * 100).floor();
          "Percentage : $percentage".printLog;
        },
      );

      // return response back
      return response;
    } on DioException catch (exception) {
      // If Exception Occur calling dioError method to Handle the Exception
      return dioError(exception);
    }
  }

  // ======================================================================
  // Error Handling

  Future<dynamic> dioError(
    DioException exception,
  ) async {
    // if response is 400 OR 401 then we will return back API response otherwise we will navigate to  Error Screen
    if (exception.type == DioExceptionType.badResponse) {
      if (exception.response!.statusCode == 400 ||
          exception.response!.statusCode == 401) {
        return exception.response;
      }
    }
    await Future.delayed(Duration.zero, () {
      // apiException(exception);
    });
  }
}
