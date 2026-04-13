import 'package:client/app/app.dart';
import 'package:client/core/di/dependency_injection.dart';
import 'package:client/features/cart/logic/cubit/cart_cubit.dart';
import 'package:client/features/wishlist/logic/cubit/wishlist_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  setupGetIt();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt<WishlistCubit>(),
        ),
        BlocProvider(
          create: (context) => getIt<CartCubit>(),
        ),
      ],
      child: const Client(),
    ),
  );
}
