import 'package:json_annotation/json_annotation.dart';
part 'product_model.g.dart';

@JsonSerializable()
class ProductModel {
  @JsonKey(name: '_id')
  final String id;
  final String name;
  final String description;
  final double price;
  final int stock;
  final dynamic category;
  final String? image;

  const ProductModel({
    required this.id,
    required this.name,
    this.description = '',
    required this.price,
    this.stock = 0,
    this.category,
    this.image,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductModelToJson(this);
}
