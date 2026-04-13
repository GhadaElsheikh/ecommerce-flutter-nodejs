import 'package:client/common/models/category_model.dart';
import 'package:client/common/models/product_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'home_data_model.g.dart';

@JsonSerializable()
class HomeDataModel {
  final List<CategoryModel> categories;
  final List<ProductModel> products;

  const HomeDataModel({
    required this.categories,
    required this.products,
  });

  factory HomeDataModel.fromJson(Map<String, dynamic> json) =>
      _$HomeDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$HomeDataModelToJson(this);
}
