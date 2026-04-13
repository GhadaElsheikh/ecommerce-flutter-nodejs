import 'package:json_annotation/json_annotation.dart';
part 'cart_request_models.g.dart';

@JsonSerializable()
class AddToCartRequest {
  final String productId;
  final int quantity;

  const AddToCartRequest({required this.productId, required this.quantity});

  Map<String, dynamic> toJson() => _$AddToCartRequestToJson(this);
}

@JsonSerializable()
class UpdateCartItemRequest {
  final int quantity;

  const UpdateCartItemRequest({required this.quantity});

  Map<String, dynamic> toJson() => _$UpdateCartItemRequestToJson(this);
}