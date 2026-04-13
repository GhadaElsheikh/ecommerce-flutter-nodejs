// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wishlist_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WishlistResponseModel _$WishlistResponseModelFromJson(
  Map<String, dynamic> json,
) => WishlistResponseModel(
  products: (json['products'] as List<dynamic>)
      .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$WishlistResponseModelToJson(
  WishlistResponseModel instance,
) => <String, dynamic>{'products': instance.products};
