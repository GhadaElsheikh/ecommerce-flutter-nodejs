import 'package:client/common/models/product_model.dart';
import 'package:client/core/network/api_result.dart';
import 'package:client/features/wishlist/data/repositories/wishlist_repository.dart';
import 'package:client/features/wishlist/logic/cubit/wishlist_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WishlistCubit extends Cubit<WishlistState> {
  final WishlistRepository repository;

  List<ProductModel> _products = [];

  WishlistCubit(this.repository) : super(const WishlistState.initial());

  Future<void> loadWishlist() async {
    emit(const WishlistState.loading());
    final result = await repository.getWishlist();

    result.when(
      success: (products) {
        _products = products;
        emit(WishlistState.success(products: _products));
      },
      failure: (error) {
        emit(
          WishlistState.failure(
            error.message ?? 'Failed to load wishlist',
          ),
        );
      },
    );
  }

  Future<void> addToWishlist(ProductModel product) async {
    if (_products.any((p) => p.id == product.id)) return;

    final result = await repository.addToWishlist(product.id);

    result.when(
      success: (_) {
        _products = [..._products, product];
        emit(WishlistState.success(products: _products));
      },
      failure: (error) {
        emit(
          WishlistState.failure(
            error.message ?? 'Failed to add to wishlist',
          ),
        );
      },
    );
  }

  Future<void> removeFromWishlist(String productId) async {
    if (!_products.any((p) => p.id == productId)) return;

    final result = await repository.removeFromWishlist(productId);

    result.when(
      success: (_) {
        _products = _products.where((p) => p.id != productId).toList();
        emit(WishlistState.success(products: _products));
      },
      failure: (error) {
        emit(
          WishlistState.failure(
            error.message ?? 'Failed to remove from wishlist',
          ),
        );
      },
    );
  }
}
