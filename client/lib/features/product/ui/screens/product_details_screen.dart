import 'package:client/common/models/product_model.dart';
import 'package:client/common/widgets/loading.dart';
import 'package:client/common/widgets/wishlist_button.dart';
import 'package:client/core/helper/spacing.dart';
import 'package:client/core/theme/app_colors.dart';
import 'package:client/core/theme/text_styles.dart';
import 'package:client/core/utils/show_app_snack.dart';
import 'package:client/features/cart/logic/cubit/cart_cubit.dart';
import 'package:client/features/cart/logic/cubit/cart_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductDetailsScreen extends StatefulWidget {
  final ProductModel product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return BlocListener<CartCubit, CartState>(
      listener: (context, state) {
        state.whenOrNull(
          failure: (message) => showAppSnack(context, message),
        );
      },
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Product Details'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_rounded),
              color: AppColors.white,
              onPressed: () => Navigator.pop(context),
            ),
          ),
          backgroundColor: AppColors.lightGrey,
          body: Column(
            children: [
              ProductImage(product: product),
              ProductInfo(product: product),
            ],
          ),
          bottomNavigationBar: ProductBottomBar(
            product: product,
            quantity: _quantity,
            onDecrement: () {
              if (_quantity > 1) setState(() => _quantity--);
            },
            onIncrement: () => setState(() => _quantity++),
          ),
        ),
      ),
    );
  }
}

class ProductImage extends StatelessWidget {
  final ProductModel product;

  const ProductImage({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 6,
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            color: AppColors.lightGrey,
            child: product.image != null
                ? Image.network(
                    product.image!,
                  )
                : Center(
                    child: Icon(
                      Icons.image_outlined,
                      size: 120.r,
                    ),
                  ),
          ),
          Positioned(
            right: 24.r,
            top: 16.r,
            child: WishlistButton(product: product, size: 36.r),
          ),
        ],
      ),
    );
  }
}

class ProductInfo extends StatelessWidget {
  final ProductModel product;

  const ProductInfo({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 4,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(46.r),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              verticalSpace(30),
              Text(
                product.name,
                style: TextStyles.heading3,
              ),
              verticalSpace(10),
              Text(
                '\$${product.price.toStringAsFixed(2)}',
                style: TextStyles.heading3.copyWith(
                  color: AppColors.primary,
                ),
              ),
              verticalSpace(10),
              Text(
                'Description',
                style: TextStyles.heading5,
              ),
              verticalSpace(5),
              Text(product.description, style: TextStyles.bodyMedium),
            ],
          ),
        ),
      ),
    );
  }
}

class ProductBottomBar extends StatelessWidget {
  final ProductModel product;
  final int quantity;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  const ProductBottomBar({
    super.key,
    required this.product,
    required this.quantity,
    required this.onDecrement,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 16.r,
        vertical: 21.r,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            blurRadius: 15,
            color: AppColors.black.withValues(alpha: 0.1),
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Row(
        children: [
          QuantityBox(
            quantity: quantity,
            onDecrement: onDecrement,
            onIncrement: onIncrement,
          ),
          const SizedBox(width: 12),

          Expanded(
            child: BlocBuilder<CartCubit, CartState>(
              builder: (context, state) {
                final isLoading = state.maybeWhen(
                  loading: () => true,
                  orElse: () => false,
                );
                return ElevatedButton(
                  onPressed: isLoading
                      ? null
                      : () => context.read<CartCubit>().addToCart(
                          product.id,
                          quantity: quantity,
                        ),
                  child: isLoading
                      ? const Loading(
                          size: 20,
                        )
                      : const Text(
                          'Add to Cart',
                        ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class QuantityBox extends StatelessWidget {
  final int quantity;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  const QuantityBox({
    super.key,
    required this.quantity,
    required this.onDecrement,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.lightGrey),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          IconButton(icon: const Icon(Icons.remove), onPressed: onDecrement),
          Text(
            '$quantity',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          IconButton(icon: const Icon(Icons.add), onPressed: onIncrement),
        ],
      ),
    );
  }
}
