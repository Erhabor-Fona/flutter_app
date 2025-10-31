import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../model/request/logout_body.dart';
import '../model/request/reset_password_body.dart';
import '../model/request/sign_in_body.dart';
import '../model/request/sign_up_body.dart';
import '../model/response/main_response_model.dart';

part 'network_api_client.g.dart';

@RestApi(baseUrl: "")
abstract class NetworkApiClient {
  factory NetworkApiClient(Dio dio, {String baseUrl}) = _NetworkApiClient;

  @POST("v1/user/sign-in")
  Future<MainResponseModel> signIn(@Body() SignInBody signInBody);

  @POST("v1/user/sign-up")
  Future<MainResponseModel> signUp(@Body() SignUpBody signUpBody);


  @PUT("v1/user/reset-password")
  Future<dynamic> resetPassword(@Body() ResetPasswordBody resetPasswordBody);

  @GET("v1/user/get-cards")
  Future<MainResponseModel> getCards();


  @PUT("v1/user/validate-password")
  Future<MainResponseModel> validatePassword(@Body() String password);

  @PUT("v1/user/delete-user")
  Future<MainResponseModel> deleteUser(@Body() String reason);

  @GET("v1/user/notifications")
  Future<MainResponseModel> getNotifications();

  @DELETE("v1/user/logout")
  Future<dynamic> logout(@Body() LogoutBody logoutBody);

}
