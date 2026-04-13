// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_request_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

// AddToCartRequest _$AddToCartRequestFromJson(Map<String, dynamic> json) =>
//     AddToCartRequest(
//       productId: json['productId'] as String,
//       quantity: (json['quantity'] as num).toInt(),
//     );

Map<String, dynamic> _$AddToCartRequestToJson(AddToCartRequest instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'quantity': instance.quantity,
    };

// UpdateCartItemRequest _$UpdateCartItemRequestFromJson(
//   Map<String, dynamic> json,
// ) => UpdateCartItemRequest(quantity: (json['quantity'] as num).toInt());

Map<String, dynamic> _$UpdateCartItemRequestToJson(
  UpdateCartItemRequest instance,
) => <String, dynamic>{'quantity': instance.quantity};
