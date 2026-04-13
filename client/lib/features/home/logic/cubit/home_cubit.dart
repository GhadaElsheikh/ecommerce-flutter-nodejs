import 'package:client/features/home/data/repositories/home_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:client/core/network/api_result.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepository _repository;

  HomeCubit(this._repository) : super(const HomeState.initial());

  Future<void> loadHome() async {
    emit(const HomeState.loading());

    final result = await _repository.getHomeData();

    result.when(
      success: (data) {
        emit(
          HomeState.success(
            categories: data.categories,
            products: data.products,
          ),
        );
      },
      failure: (apiError) {
        emit(HomeState.failure(apiError.message ?? 'Failed to load home data'));
      },
    );
  }
}
