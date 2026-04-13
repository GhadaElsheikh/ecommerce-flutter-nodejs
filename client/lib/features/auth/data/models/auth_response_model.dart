import 'package:client/features/auth/data/models/user_model.dart';
import 'package:json_annotation/json_annotation.dart';
 part 'auth_response_model.g.dart';
@JsonSerializable()
class AuthResponseModel {
  final UserModel user;
  final String accessToken;
  final String refreshToken;
 
  const AuthResponseModel({
   required this.user,
    required this.accessToken,
    required this.refreshToken,
  });
 
  factory AuthResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseModelFromJson(json);
 
  Map<String, dynamic> toJson() => _$AuthResponseModelToJson(this);
}

