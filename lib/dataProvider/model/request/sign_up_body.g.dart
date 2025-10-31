// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_up_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SignUpBodyImpl _$$SignUpBodyImplFromJson(Map<String, dynamic> json) =>
    _$SignUpBodyImpl(
      name: json['name'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
      fcmToken: json['fcmToken'] as String,
      deviceId: json['deviceId'] as String,
      deviceName: json['deviceName'] as String,
    );

Map<String, dynamic> _$$SignUpBodyImplToJson(_$SignUpBodyImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'email': instance.email,
      'password': instance.password,
      'fcmToken': instance.fcmToken,
      'deviceId': instance.deviceId,
      'deviceName': instance.deviceName,
    };
