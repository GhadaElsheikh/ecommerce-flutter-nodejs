import 'package:client/common/models/product_model.dart';
import 'package:json_annotation/json_annotation.dart';
part 'wishlist_response_model.g.dart';

@JsonSerializable()
class WishlistResponseModel {
  final List<ProductModel> products;

  const WishlistResponseModel({required this.products});

  factory WishlistResponseModel.fromJson(Map<String, dynamic> json) =>
      _$WishlistResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$WishlistResponseModelToJson(this);
}
