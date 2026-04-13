import 'package:client/common/repositories/products_repository.dart';
import 'package:client/core/network/api_result.dart';
import 'package:client/features/search/logic/cubit/search_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchCubit extends Cubit<SearchState> {
  final ProductsRepository repository;

  SearchCubit(this.repository) : super(const SearchState.initial());

  Future<void> search(String query) async {
    emit(const SearchState.loading());

    final result = await repository.getProducts(search: query);

    result.when(
      success: (products) {
        emit(SearchState.success(products: products));
      },
      failure: (error) {
        emit(
          SearchState.failure(
            error.message ?? 'Search failed',
          ),
        );
      },
    );
  }

  void reset() {
    emit(const SearchState.initial());
  }
}
