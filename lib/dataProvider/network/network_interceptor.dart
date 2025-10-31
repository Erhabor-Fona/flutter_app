import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

import '../../helper/constant/common_keys.dart';
import '../../helper/constant/constants_resource.dart';
import '../../helper/utils/hive_utils.dart';
import '../../helper/utils/utils.dart';

class NetworkInterceptor extends Interceptor {
  static const _responseLocator = 'assets/json/response_locator.json';

  @override
  Future onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    Utils.console("Network Request Initiated");
    Utils.console("request body ${options.data.toString()}");
    Utils.console("request headers ${options.headers.toString()}");
    Utils.console("request base url ${options.baseUrl.toString()}");
    Utils.console("request endpoint ${options.path.toString()}");

    /// make sure if you added any response json file in assets/json then also add key(end-point) and value(response file path)
    /// of that response file in response_locator.json

    final Map<String, dynamic> responseLocator =
        jsonDecode(await rootBundle.loadString(_responseLocator));

    if (responseLocator.containsKey(options.path)) {
      Utils.console('Getting mock response...');
      await Future.delayed(
        const Duration(seconds: ConstantsResource.MOCK_API_DELAY),
      );

      final data = await rootBundle.load(responseLocator[options.path]);

      final encodedData = utf8.decode(
        data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
      );

      final response =
          encodedData.isEmpty ? encodedData : json.decode(encodedData);

      /// un-comment for sending unknown response
      // handler.reject(
      //   DioError(requestOptions: options),
      // );

      /// un-comment for sending server known response with status code
      // handler.reject(DioError(
      //     requestOptions: options,
      //     response: Response<Map<String, dynamic>>(
      //       requestOptions: options,
      //       data: {
      //         "response": {
      //           "status": false,
      //           "message": "This response is from server"
      //         }
      //       },
      //       statusCode: 400,
      //     )));
      Utils.console("Got mock response: $response");

      handler.resolve(Response(
        requestOptions: options,
        data: response,
      ));
    } else {
      Utils.console('No json found hitting endpoint...');

      final String? jwtToken = HiveBox().getValue(key: CommonKeys.JWT_KEY);
      if (jwtToken != null) {
        options.headers[CommonKeys.AUTHORIZATION_KEY] = 'Bearer $jwtToken';
      }

      handler.next(options);
    }
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    super.onResponse(response, handler);

    Utils.console("Got response from API ${response.data}");
  }

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) {
    super.onError(err, handler);

    Utils.console("Got error on network request ${err.error}");
  }
}
