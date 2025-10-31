import 'package:freezed_annotation/freezed_annotation.dart';

part 'logout_body.freezed.dart';
part 'logout_body.g.dart';

@freezed
class LogoutBody with _$LogoutBody {
  const factory LogoutBody({
    required String deviceId,
  }) = _LogoutBody;

  factory LogoutBody.fromJson(Map<String, dynamic> json) =>
      _$LogoutBodyFromJson(json);
}
