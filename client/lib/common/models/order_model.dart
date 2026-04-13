import 'package:json_annotation/json_annotation.dart';
part 'order_model.g.dart';

@JsonSerializable()
class OrderModel {
  @JsonKey(name: '_id')
  final String id;
  @JsonKey(defaultValue: [])
  final List<OrderItemModel> products;

  final double totalPrice;

  final String status;

  const OrderModel({
    required this.id,
    required this.products,
    required this.totalPrice,
    required this.status,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) =>
      _$OrderModelFromJson(json);

  Map<String, dynamic> toJson() => _$OrderModelToJson(this);
}

@JsonSerializable()
class OrderItemModel {
  @JsonKey(name: '_id')
  final String id;

  final OrderProductModel product;

  final int quantity;

  const OrderItemModel({
    required this.id,
    required this.product,
    required this.quantity,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) =>
      _$OrderItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$OrderItemModelToJson(this);

  double get totalPrice => product.price * quantity;
}

@JsonSerializable()
class OrderProductModel {
  @JsonKey(name: '_id')
  final String id;
  final String name;
  final double price;
  final String? image;

  const OrderProductModel({
    required this.id,
    required this.name,
    required this.price,
    this.image,
  });

  factory OrderProductModel.fromJson(Map<String, dynamic> json) =>
      _$OrderProductModelFromJson(json);

  Map<String, dynamic> toJson() => _$OrderProductModelToJson(this);
}
