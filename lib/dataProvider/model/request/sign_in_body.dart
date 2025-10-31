import 'package:freezed_annotation/freezed_annotation.dart';

part 'sign_in_body.freezed.dart';
part 'sign_in_body.g.dart';

@freezed
class SignInBody with _$SignInBody {
  const factory SignInBody({
    required String email,
    required String password,
    required String fcmToken,
    required String deviceId,
    required String deviceName,
  }) = _SignInBody;

  factory SignInBody.fromJson(Map<String, dynamic> json) =>
      _$SignInBodyFromJson(json);
}
