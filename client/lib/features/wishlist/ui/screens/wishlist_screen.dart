import 'package:client/common/widgets/empty_view.dart';
import 'package:client/common/widgets/failure_view.dart';
import 'package:client/common/widgets/loading.dart';
import 'package:client/common/widgets/products_grid.dart';
import 'package:client/features/wishlist/logic/cubit/wishlist_cubit.dart';
import 'package:client/features/wishlist/logic/cubit/wishlist_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  @override
  void initState() {
    super.initState();
    context.read<WishlistCubit>().loadWishlist();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Wishlist',
        ),
      ),
      body: BlocBuilder<WishlistCubit, WishlistState>(
        builder: (context, state) {
          return state.when(
            initial: () => const SizedBox(),
            loading: () => const Center(
              child: Loading(),
            ),
            failure: (message) => FailureView(message: message),
            success: (products) {
              if (products.isEmpty) {
                return const EmptyView(
                  icon: Icons.favorite_border,
                  title: 'No favorites yet',
                  description:
                      'Tap the heart icon on any product\nto save it here',
                );
              }
              return Padding(
                padding: EdgeInsets.all(12.r),
                child: ProductsGrid(products: products),
              );
            },
          );
        },
      ),
    );
  }
}
