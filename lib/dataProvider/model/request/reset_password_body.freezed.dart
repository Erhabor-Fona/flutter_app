// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reset_password_body.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ResetPasswordBody _$ResetPasswordBodyFromJson(Map<String, dynamic> json) {
  return _ResetPasswordBody.fromJson(json);
}

/// @nodoc
mixin _$ResetPasswordBody {
  String get email => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;

  /// Serializes this ResetPasswordBody to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ResetPasswordBody
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ResetPasswordBodyCopyWith<ResetPasswordBody> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ResetPasswordBodyCopyWith<$Res> {
  factory $ResetPasswordBodyCopyWith(
          ResetPasswordBody value, $Res Function(ResetPasswordBody) then) =
      _$ResetPasswordBodyCopyWithImpl<$Res, ResetPasswordBody>;
  @useResult
  $Res call({String email, String password});
}

/// @nodoc
class _$ResetPasswordBodyCopyWithImpl<$Res, $Val extends ResetPasswordBody>
    implements $ResetPasswordBodyCopyWith<$Res> {
  _$ResetPasswordBodyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ResetPasswordBody
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = null,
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ResetPasswordBodyImplCopyWith<$Res>
    implements $ResetPasswordBodyCopyWith<$Res> {
  factory _$$ResetPasswordBodyImplCopyWith(_$ResetPasswordBodyImpl value,
          $Res Function(_$ResetPasswordBodyImpl) then) =
      __$$ResetPasswordBodyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String email, String password});
}

/// @nodoc
class __$$ResetPasswordBodyImplCopyWithImpl<$Res>
    extends _$ResetPasswordBodyCopyWithImpl<$Res, _$ResetPasswordBodyImpl>
    implements _$$ResetPasswordBodyImplCopyWith<$Res> {
  __$$ResetPasswordBodyImplCopyWithImpl(_$ResetPasswordBodyImpl _value,
      $Res Function(_$ResetPasswordBodyImpl) _then)
      : super(_value, _then);

  /// Create a copy of ResetPasswordBody
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = null,
  }) {
    return _then(_$ResetPasswordBodyImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ResetPasswordBodyImpl implements _ResetPasswordBody {
  const _$ResetPasswordBodyImpl({required this.email, required this.password});

  factory _$ResetPasswordBodyImpl.fromJson(Map<String, dynamic> json) =>
      _$$ResetPasswordBodyImplFromJson(json);

  @override
  final String email;
  @override
  final String password;

  @override
  String toString() {
    return 'ResetPasswordBody(email: $email, password: $password)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ResetPasswordBodyImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, email, password);

  /// Create a copy of ResetPasswordBody
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ResetPasswordBodyImplCopyWith<_$ResetPasswordBodyImpl> get copyWith =>
      __$$ResetPasswordBodyImplCopyWithImpl<_$ResetPasswordBodyImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ResetPasswordBodyImplToJson(
      this,
    );
  }
}

abstract class _ResetPasswordBody implements ResetPasswordBody {
  const factory _ResetPasswordBody(
      {required final String email,
      required final String password}) = _$ResetPasswordBodyImpl;

  factory _ResetPasswordBody.fromJson(Map<String, dynamic> json) =
      _$ResetPasswordBodyImpl.fromJson;

  @override
  String get email;
  @override
  String get password;

  /// Create a copy of ResetPasswordBody
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ResetPasswordBodyImplCopyWith<_$ResetPasswordBodyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
