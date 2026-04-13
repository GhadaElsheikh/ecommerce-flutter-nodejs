import 'package:client/common/models/category_model.dart';
import 'package:client/common/models/product_model.dart';
import 'package:client/core/di/dependency_injection.dart';
import 'package:client/features/auth/logic/cubit/auth_cubit.dart';
import 'package:client/features/cart/ui/screens/checkout_screen.dart';
import 'package:client/features/cart/ui/screens/order_success_screen.dart';
import 'package:client/features/category/logic/cubit/category_products_cubit.dart';
import 'package:client/features/category/ui/screens/categories_screen.dart';
import 'package:client/features/category/ui/screens/category_products_screen.dart';
import 'package:client/features/product/ui/screens/product_details_screen.dart';
import 'package:client/features/search/logic/cubit/search_cubit.dart';
import 'package:client/features/shell/ui/screens/app_shell.dart';
import 'package:flutter/material.dart';
import 'package:client/core/router/app_routes.dart';
import 'package:client/features/onboarding/ui/screens/onboading_screen.dart';
import 'package:client/features/auth/ui/screens/login_screen.dart';
import 'package:client/features/auth/ui/screens/sign_up_screen.dart';
import 'package:client/features/search/ui/screens/search_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRouter {
  static Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.onboarding:
        return MaterialPageRoute(builder: (_) => const OnboadingScreen());

      case AppRoutes.login:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<AuthCubit>(),
            child: const LoginScreen(),
          ),
        );

      case AppRoutes.signUp:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<AuthCubit>(),
            child: const SignUpScreen(),
          ),
        );

      case AppRoutes.shell:
        return MaterialPageRoute(builder: (_) => const AppShell());

      case AppRoutes.categories:
        final categories = settings.arguments as List<CategoryModel>;
        return MaterialPageRoute(
          builder: (_) => CategoriesScreen(
            categories: categories,
          ),
        );

      case AppRoutes.categoryProducts:
        final category = settings.arguments as CategoryModel;
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<CategoryProductsCubit>(),
            child: CategoryProductsScreen(
              category: category,
            ),
          ),
        );

      case AppRoutes.productDetails:
        final product = settings.arguments as ProductModel;
        return MaterialPageRoute(
          builder: (_) => ProductDetailsScreen(
            product: product,
          ),
        );

      case AppRoutes.search:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<SearchCubit>(),
            child: const SearchScreen(),
          ),
        );
      case AppRoutes.checkout:
        final price = settings.arguments as double;
        return MaterialPageRoute(
          builder: (_) => CheckoutScreen(totalPrice: price),
        );
      case AppRoutes.orderSuccess:
        return MaterialPageRoute(
          builder: (_) => const OrderSuccessScreen(),
        );

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('No route found'))),
        );
    }
  }
}
