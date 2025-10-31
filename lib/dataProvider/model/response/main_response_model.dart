import 'package:drivelink/dataProvider/model/response/response_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'main_response_model.freezed.dart';
part 'main_response_model.g.dart';

@freezed
class MainResponseModel with _$MainResponseModel {
  const factory MainResponseModel({
    required ResponseModel response,
  }) = _MainResponseModel;

  factory MainResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MainResponseModelFromJson(json);
}
