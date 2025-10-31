// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sign_up_body.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SignUpBody _$SignUpBodyFromJson(Map<String, dynamic> json) {
  return _SignUpBody.fromJson(json);
}

/// @nodoc
mixin _$SignUpBody {
  String get name => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;
  String get fcmToken => throw _privateConstructorUsedError;
  String get deviceId => throw _privateConstructorUsedError;
  String get deviceName => throw _privateConstructorUsedError;

  /// Serializes this SignUpBody to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SignUpBody
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SignUpBodyCopyWith<SignUpBody> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SignUpBodyCopyWith<$Res> {
  factory $SignUpBodyCopyWith(
          SignUpBody value, $Res Function(SignUpBody) then) =
      _$SignUpBodyCopyWithImpl<$Res, SignUpBody>;
  @useResult
  $Res call(
      {String name,
      String email,
      String password,
      String fcmToken,
      String deviceId,
      String deviceName});
}

/// @nodoc
class _$SignUpBodyCopyWithImpl<$Res, $Val extends SignUpBody>
    implements $SignUpBodyCopyWith<$Res> {
  _$SignUpBodyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SignUpBody
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? email = null,
    Object? password = null,
    Object? fcmToken = null,
    Object? deviceId = null,
    Object? deviceName = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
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
abstract class _$$SignUpBodyImplCopyWith<$Res>
    implements $SignUpBodyCopyWith<$Res> {
  factory _$$SignUpBodyImplCopyWith(
          _$SignUpBodyImpl value, $Res Function(_$SignUpBodyImpl) then) =
      __$$SignUpBodyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String name,
      String email,
      String password,
      String fcmToken,
      String deviceId,
      String deviceName});
}

/// @nodoc
class __$$SignUpBodyImplCopyWithImpl<$Res>
    extends _$SignUpBodyCopyWithImpl<$Res, _$SignUpBodyImpl>
    implements _$$SignUpBodyImplCopyWith<$Res> {
  __$$SignUpBodyImplCopyWithImpl(
      _$SignUpBodyImpl _value, $Res Function(_$SignUpBodyImpl) _then)
      : super(_value, _then);

  /// Create a copy of SignUpBody
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? email = null,
    Object? password = null,
    Object? fcmToken = null,
    Object? deviceId = null,
    Object? deviceName = null,
  }) {
    return _then(_$SignUpBodyImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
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
class _$SignUpBodyImpl implements _SignUpBody {
  const _$SignUpBodyImpl(
      {required this.name,
      required this.email,
      required this.password,
      required this.fcmToken,
      required this.deviceId,
      required this.deviceName});

  factory _$SignUpBodyImpl.fromJson(Map<String, dynamic> json) =>
      _$$SignUpBodyImplFromJson(json);

  @override
  final String name;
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
    return 'SignUpBody(name: $name, email: $email, password: $password, fcmToken: $fcmToken, deviceId: $deviceId, deviceName: $deviceName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SignUpBodyImpl &&
            (identical(other.name, name) || other.name == name) &&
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
  int get hashCode => Object.hash(
      runtimeType, name, email, password, fcmToken, deviceId, deviceName);

  /// Create a copy of SignUpBody
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SignUpBodyImplCopyWith<_$SignUpBodyImpl> get copyWith =>
      __$$SignUpBodyImplCopyWithImpl<_$SignUpBodyImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SignUpBodyImplToJson(
      this,
    );
  }
}

abstract class _SignUpBody implements SignUpBody {
  const factory _SignUpBody(
      {required final String name,
      required final String email,
      required final String password,
      required final String fcmToken,
      required final String deviceId,
      required final String deviceName}) = _$SignUpBodyImpl;

  factory _SignUpBody.fromJson(Map<String, dynamic> json) =
      _$SignUpBodyImpl.fromJson;

  @override
  String get name;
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

  /// Create a copy of SignUpBody
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SignUpBodyImplCopyWith<_$SignUpBodyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
