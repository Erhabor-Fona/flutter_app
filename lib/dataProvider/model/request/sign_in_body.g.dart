// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_in_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SignInBodyImpl _$$SignInBodyImplFromJson(Map<String, dynamic> json) =>
    _$SignInBodyImpl(
      email: json['email'] as String,
      password: json['password'] as String,
      fcmToken: json['fcmToken'] as String,
      deviceId: json['deviceId'] as String,
      deviceName: json['deviceName'] as String,
    );

Map<String, dynamic> _$$SignInBodyImplToJson(_$SignInBodyImpl instance) =>
    <String, dynamic>{
      'email': instance.email,
      'password': instance.password,
      'fcmToken': instance.fcmToken,
      'deviceId': instance.deviceId,
      'deviceName': instance.deviceName,
    };
