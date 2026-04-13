import 'package:client/common/widgets/empty_view.dart';
import 'package:client/common/widgets/failure_view.dart';
import 'package:client/common/widgets/loading.dart';
import 'package:client/core/helper/spacing.dart';
import 'package:client/core/router/app_routes.dart';
import 'package:client/core/theme/app_colors.dart';
import 'package:client/core/theme/text_styles.dart';
import 'package:client/features/cart/data/models/cart_model.dart';
import 'package:client/features/cart/logic/cubit/cart_cubit.dart';
import 'package:client/features/cart/logic/cubit/cart_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  initState() {
    super.initState();
    context.read<CartCubit>().getCart();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
      ),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          return state.when(
            initial: () => const SizedBox(),
            loading: () => const Center(child: Loading()),
            loaded: (cart) => cart.products.isEmpty
                ? const EmptyCart()
                : CartContent(cart: cart),
            checkedOut: () => const EmptyCart(),
            failure: (message) => FailureView(message: message),
          );
        },
      ),
    );
  }
}

class EmptyCart extends StatelessWidget {
  const EmptyCart({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyView(
      icon: Icons.shopping_cart_outlined,
      title: 'Your cart is empty',
      description: 'Add items to get started',
    );
  }
}

class CartContent extends StatelessWidget {
  final CartModel cart;
  const CartContent({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
            itemCount: cart.products.length,
            separatorBuilder: (_, _) => verticalSpace(12),
            itemBuilder: (_, i) => CartItemCard(item: cart.products[i]),
          ),
        ),
        CheckoutButton(totalPrice: cart.totalPrice),
      ],
    );
  }
}

class CartItemCard extends StatelessWidget {
  final CartItemModel item;
  const CartItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CartCubit>();

    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withAlpha(13),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 72.w,
            height: 72.h,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: item.product.image != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: Image.network(
                      item.product.image!,
                      fit: BoxFit.cover,
                    ),
                  )
                : Icon(
                    Icons.image_outlined,
                    size: 36.r,
                    color: AppColors.white,
                  ),
          ),
          horizontalSpace(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.product.name,
                  style: TextStyles.heading6,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                verticalSpace(4),
                Text(
                  '\$${item.product.price.toStringAsFixed(2)}',
                  style: TextStyles.heading4.copyWith(
                    fontSize: 14.sp,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              QuantityButton(
                icon: Icons.remove,
                onTap: () {
                  if (item.id == null) return;
                  item.quantity > 1
                      ? cubit.updateCartItem(item.id!, item.quantity - 1)
                      : cubit.removeCartItem(item.id!);
                },
              ),
              SizedBox(
                width: 32.w,
                child: Text(
                  '${item.quantity}',
                  textAlign: TextAlign.center,
                  style: TextStyles.heading6,
                ),
              ),
              QuantityButton(
                icon: Icons.add,
                onTap: () {
                  if (item.id == null) return;
                  cubit.updateCartItem(item.id!, item.quantity + 1);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class QuantityButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const QuantityButton({
    super.key,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28.r,
        height: 28.r,
        decoration: const BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColors.white, size: 16.r),
      ),
    );
  }
}

class CheckoutButton extends StatelessWidget {
  final double totalPrice;
  const CheckoutButton({super.key, required this.totalPrice});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.r, vertical: 24.r),
      child: ElevatedButton.icon(
        onPressed: () => Navigator.pushNamed(
          context,
          AppRoutes.checkout,
          arguments: totalPrice,
        ),
        icon: Icon(
          Icons.shopping_cart_checkout,
          size: 18.r,
          color: AppColors.white,
        ),
        label: const Text('Checkout'),
      ),
    );
  }
}
