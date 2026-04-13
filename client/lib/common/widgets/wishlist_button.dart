import 'package:client/common/models/product_model.dart';
import 'package:client/core/theme/app_colors.dart';
import 'package:client/features/wishlist/logic/cubit/wishlist_cubit.dart';
import 'package:client/features/wishlist/logic/cubit/wishlist_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WishlistButton extends StatelessWidget {
  const WishlistButton({
    super.key,
    required this.product,
    this.size,
    this.color,
  });

  final ProductModel product;
  final double? size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WishlistCubit, WishlistState>(
      builder: (context, state) {
        final isFavorite = state.maybeWhen(
          success: (products) => products.any((p) => p.id == product.id),
          orElse: () => false,
        );

        return InkWell(
          onTap: () {
            final cubit = context.read<WishlistCubit>();
            isFavorite
                ? cubit.removeFromWishlist(product.id)
                : cubit.addToWishlist(product);
          },
          child: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            size: size ?? 24.r,
            color: color ?? AppColors.primary,
          ),
        );
      },
    );
  }
}
