// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sign_in_body.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SignInBody _$SignInBodyFromJson(Map<String, dynamic> json) {
  return _SignInBody.fromJson(json);
}

/// @nodoc
mixin _$SignInBody {
  String get email => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;
  String get fcmToken => throw _privateConstructorUsedError;
  String get deviceId => throw _privateConstructorUsedError;
  String get deviceName => throw _privateConstructorUsedError;

  /// Serializes this SignInBody to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SignInBody
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SignInBodyCopyWith<SignInBody> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SignInBodyCopyWith<$Res> {
  factory $SignInBodyCopyWith(
          SignInBody value, $Res Function(SignInBody) then) =
      _$SignInBodyCopyWithImpl<$Res, SignInBody>;
  @useResult
  $Res call(
      {String email,
      String password,
      String fcmToken,
      String deviceId,
      String deviceName});
}

/// @nodoc
class _$SignInBodyCopyWithImpl<$Res, $Val extends SignInBody>
    implements $SignInBodyCopyWith<$Res> {
  _$SignInBodyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SignInBody
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = null,
    Object? fcmToken = null,
    Object? deviceId = null,
    Object? deviceName = null,
  }) {
    return _then(_value.copyWith(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      fcmToken: null == fcmToken
          ? _value.fcmToken
          : fcmToken // ignore: cast_nullable_to_non_nullable
              as String,
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      deviceName: null == deviceName
          ? _value.deviceName
          : deviceName // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SignInBodyImplCopyWith<$Res>
    implements $SignInBodyCopyWith<$Res> {
  factory _$$SignInBodyImplCopyWith(
          _$SignInBodyImpl value, $Res Function(_$SignInBodyImpl) then) =
      __$$SignInBodyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String email,
      String password,
      String fcmToken,
      String deviceId,
      String deviceName});
}

/// @nodoc
class __$$SignInBodyImplCopyWithImpl<$Res>
    extends _$SignInBodyCopyWithImpl<$Res, _$SignInBodyImpl>
    implements _$$SignInBodyImplCopyWith<$Res> {
  __$$SignInBodyImplCopyWithImpl(
      _$SignInBodyImpl _value, $Res Function(_$SignInBodyImpl) _then)
      : super(_value, _then);

  /// Create a copy of SignInBody
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = null,
    Object? fcmToken = null,
    Object? deviceId = null,
    Object? deviceName = null,
  }) {
    return _then(_$SignInBodyImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      fcmToken: null == fcmToken
          ? _value.fcmToken
          : fcmToken // ignore: cast_nullable_to_non_nullable
              as String,
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      deviceName: null == deviceName
          ? _value.deviceName
          : deviceName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SignInBodyImpl implements _SignInBody {
  const _$SignInBodyImpl(
      {required this.email,
      required this.password,
      required this.fcmToken,
      required this.deviceId,
      required this.deviceName});

  factory _$SignInBodyImpl.fromJson(Map<String, dynamic> json) =>
      _$$SignInBodyImplFromJson(json);

  @override
  final String email;
  @override
  final String password;
  @override
  final String fcmToken;
  @override
  final String deviceId;
  @override
  final String deviceName;

  @override
  String toString() {
    return 'SignInBody(email: $email, password: $password, fcmToken: $fcmToken, deviceId: $deviceId, deviceName: $deviceName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SignInBodyImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.fcmToken, fcmToken) ||
                other.fcmToken == fcmToken) &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.deviceName, deviceName) ||
                other.deviceName == deviceName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, email, password, fcmToken, deviceId, deviceName);

  /// Create a copy of SignInBody
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SignInBodyImplCopyWith<_$SignInBodyImpl> get copyWith =>
      __$$SignInBodyImplCopyWithImpl<_$SignInBodyImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SignInBodyImplToJson(
      this,
    );
  }
}

abstract class _SignInBody implements SignInBody {
  const factory _SignInBody(
      {required final String email,
      required final String password,
      required final String fcmToken,
      required final String deviceId,
      required final String deviceName}) = _$SignInBodyImpl;

  factory _SignInBody.fromJson(Map<String, dynamic> json) =
      _$SignInBodyImpl.fromJson;

  @override
  String get email;
  @override
  String get password;
  @override
  String get fcmToken;
  @override
  String get deviceId;
  @override
  String get deviceName;

  /// Create a copy of SignInBody
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SignInBodyImplCopyWith<_$SignInBodyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
