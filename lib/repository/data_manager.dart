import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import 'package:http/http.dart' as http;
import '../dataProvider/model/request/logout_body.dart';
import '../dataProvider/model/request/reset_password_body.dart';
import '../dataProvider/model/request/sign_in_body.dart';
import '../dataProvider/model/request/sign_up_body.dart';
import '../dataProvider/model/response/main_response_model.dart';
import '../dataProvider/model/response/response_model.dart';
import '../dataProvider/network/network_api_client.dart';
import '../helper/constant/common_keys.dart';
import '../helper/constant/constants_resource.dart';
import '../helper/constant/strings_resource.dart';
import '../helper/utils/utils.dart';
import '../main.dart';
import 'data_manager_imp.dart';

class DataManager implements DataManagerImp {
  late final NetworkApiClient _networkApiClient;

  DataManager({required NetworkApiClient networkApiClient}) {
    _networkApiClient = networkApiClient;
  }

  @override
  Future<MainResponseModel> signIn(SignInBody signInBody) {
    return _networkApiClient
        .signIn(signInBody)
        .then((successResponse) => successResponse)
        .catchError((e) {
      switch (e.runtimeType) {
        case DioError:
          Utils.console("Exception: $e");
          return errorHandling(e);
        default:
          Utils.console("Exception: $e");
          return const MainResponseModel(
            response: ResponseModel(
              status: false,
              message: StringsResource.STR_STH_WRONG,
              errorCode: "",
            ),
          );
      }
    });
  }

  @override
  Future<MainResponseModel> signUp(SignUpBody signUpBody) {
    return _networkApiClient
        .signUp(signUpBody)
        .then((successResponse) => successResponse)
        .catchError((e) {
      switch (e.runtimeType) {
        case DioError:
          return errorHandling(e);
        default:
          Utils.console("Exception: $e");
          return const MainResponseModel(
            response: ResponseModel(
              status: false,
              message: StringsResource.STR_STH_WRONG,
              errorCode: "",
            ),
          );
      }
    });
  }

  @override
  Future<MainResponseModel> deleteAccount(String reason) {
    return _networkApiClient
        .deleteUser(reason)
        .then((successResponse) => successResponse)
        .catchError((e) {
      switch (e.runtimeType) {
        case DioError:
          return errorHandling(e);
        default:
          Utils.console("Exception: $e");
          return const MainResponseModel(
            response: ResponseModel(
              status: false,
              message: StringsResource.STR_STH_WRONG,
              errorCode: "",
            ),
          );
      }
    });
  }

  @override
  Future<MainResponseModel> getNotifications() {
    return _networkApiClient
        .getNotifications()
        .then((successResponse) => successResponse)
        .catchError((e) {
      switch (e.runtimeType) {
        case DioError:
          return errorHandling(e);
        default:
          Utils.console("Exception: $e");
          return const MainResponseModel(
            response: ResponseModel(
              status: false,
              message: StringsResource.STR_STH_WRONG,
              errorCode: "",
            ),
          );
      }
    });
  }




  @override
  Future<dynamic> logout(LogoutBody logoutBody) {
    return _networkApiClient
        .logout(logoutBody)
        .then((successResponse) => successResponse)
        .catchError((e) {
      switch (e.runtimeType) {
        case DioError:
          Utils.console("error${e.toString()}");
          return errorHandling(e);
        default:
          Utils.console("Exception: $e");
          return const MainResponseModel(
            response: ResponseModel(
              status: false,
              message: StringsResource.STR_STH_WRONG,
              errorCode: "",
            ),
          );
      }
    });
  }

  @override
  Future<dynamic> resetPassword(ResetPasswordBody resetPasswordBody) {
    return _networkApiClient
        .resetPassword(resetPasswordBody)
        .then((successResponse) => successResponse)
        .catchError((e) {
      switch (e.runtimeType) {
        case DioError:
          Utils.console("error${e.toString()}");
          return errorHandling(e);
        default:
          Utils.console("Exception: $e");
          return const MainResponseModel(
            response: ResponseModel(
              status: false,
              message: StringsResource.STR_STH_WRONG,
              errorCode: "",
            ),
          );
      }
    });
  }





  MainResponseModel errorHandling(DioError e) {
    final errorResponse = e.response;
    if (errorResponse?.data['response'] != null) {
      var jsonResponse = MainResponseModel.fromJson(errorResponse?.data);
      return MainResponseModel(
          response: ResponseModel(
              message: jsonResponse.response.message,
              status: jsonResponse.response.status,
              errorCode: errorResponse?.statusCode));
    } else {
      return MainResponseModel(
          response: ResponseModel(
              message: StringsResource.STR_STH_WRONG,
              status: false,
              errorCode: errorResponse?.statusCode));
    }
  }
}
