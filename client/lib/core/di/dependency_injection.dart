import 'package:client/common/repositories/products_repository.dart';
import 'package:client/core/network/api_services.dart';
import 'package:client/features/auth/data/repositories/auth_repository.dart';
import 'package:client/features/auth/logic/cubit/auth_cubit.dart';
import 'package:client/features/cart/data/repositories/cart_repository.dart';
import 'package:client/features/cart/logic/cubit/cart_cubit.dart';
import 'package:client/features/category/logic/cubit/category_products_cubit.dart';
import 'package:client/features/home/data/repositories/home_repository.dart';
import 'package:client/features/home/logic/cubit/home_cubit.dart';
import 'package:client/features/order/data/repositories/orders_repository.dart';
import 'package:client/features/order/logic/cubit/orders_cubit.dart';
import 'package:client/features/search/logic/cubit/search_cubit.dart';
import 'package:client/features/wishlist/data/repositories/wishlist_repository.dart';
import 'package:client/features/wishlist/logic/cubit/wishlist_cubit.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupGetIt() {
  getIt.registerLazySingleton<ApiService>(() => ApiService.create());

  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepository(getIt<ApiService>()),
  );

  getIt.registerFactory<AuthCubit>(
    () => AuthCubit(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<WishlistRepository>(
    () => WishlistRepository(
      getIt<ApiService>(),
    ),
  );
  getIt.registerLazySingleton<WishlistCubit>(
    () => WishlistCubit(getIt<WishlistRepository>()),
  );

  getIt.registerLazySingleton<OrdersRepository>(
    () => OrdersRepository(getIt<ApiService>()),
  );

  getIt.registerFactory<OrdersCubit>(
    () => OrdersCubit(getIt<OrdersRepository>()),
  );

  getIt.registerLazySingleton<ProductsRepository>(
    () => ProductsRepository(getIt<ApiService>()),
  );

  getIt.registerLazySingleton<HomeRepository>(
    () => HomeRepository(getIt<ApiService>(), getIt<ProductsRepository>()),
  );

  getIt.registerFactory<HomeCubit>(
    () => HomeCubit(getIt<HomeRepository>()),
  );

  getIt.registerFactory<CategoryProductsCubit>(
    () => CategoryProductsCubit(getIt<ProductsRepository>()),
  );

  getIt.registerFactory<SearchCubit>(
    () => SearchCubit(getIt<ProductsRepository>()),
  );

  getIt.registerLazySingleton<CartRepository>(
    () => CartRepository(getIt<ApiService>()),
  );

  getIt.registerLazySingleton<CartCubit>(
    () => CartCubit(getIt<CartRepository>()),
  );
}
