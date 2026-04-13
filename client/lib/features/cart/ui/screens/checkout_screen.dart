import 'package:client/core/helper/spacing.dart';
import 'package:client/core/router/app_routes.dart';
import 'package:client/core/theme/app_colors.dart';
import 'package:client/core/theme/text_styles.dart';
import 'package:client/features/cart/logic/cubit/cart_cubit.dart';
import 'package:client/features/cart/logic/cubit/cart_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CheckoutScreen extends StatefulWidget {
  final double totalPrice;
  const CheckoutScreen({super.key, required this.totalPrice});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _addressController = TextEditingController();

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CartCubit, CartState>(
      listener: (context, state) {
        state.whenOrNull(
          checkedOut: () =>
              Navigator.pushReplacementNamed(context, AppRoutes.orderSuccess),
          failure: (message) => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(message), backgroundColor: AppColors.error),
          ),
        );
      }, 
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Checkout'),
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_rounded,
              color: AppColors.white,
              size: 21.r,
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {
            final isLoading = state.maybeWhen(
              loading: () => true,
              orElse: () => false,
            );
            return SingleChildScrollView(
              padding: EdgeInsets.all(20.r),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Delivery Address', style: TextStyles.heading4),
                    verticalSpace(20),
                    AddressField(controller: _addressController),
                    verticalSpace(32),
                    OrderSummary(totalPrice: widget.totalPrice),
                    verticalSpace(24),
                    PlaceOrderButton(
                      isLoading: isLoading,
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          context.read<CartCubit>().placeOrder();
                        }
                      },
                    ),
                    verticalSpace(20),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class AddressField extends StatelessWidget {
  final TextEditingController controller;
  const AddressField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: (v) => v == null || v.isEmpty ? 'Enter your address' : null,
      maxLines: 3,
      decoration: const InputDecoration(
        labelText: 'Full Address',
        prefixIcon: Icon(Icons.location_on_outlined, color: AppColors.primary),
      ),
    );
  }
}

class OrderSummary extends StatelessWidget {
  final double totalPrice;
  const OrderSummary({super.key, required this.totalPrice});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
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
      child: Column(
        children: [
          OrderSummaryRow(
            label: 'Subtotal',
            value: '\$${totalPrice.toStringAsFixed(2)}',
          ),
          verticalSpace(8),
          const OrderSummaryRow(
            label: 'Shipping',
            value: 'Free',
            valueColor: AppColors.primary,
          ),
          Divider(height: 24.h),
          OrderSummaryRow(
            label: 'Total',
            value: '\$${totalPrice.toStringAsFixed(2)}',
            isBold: true,
          ),
        ],
      ),
    );
  }
}

class OrderSummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool isBold;

  const OrderSummaryRow({
    super.key,
    required this.label,
    required this.value,
    this.valueColor,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    final style = isBold ? TextStyles.heading5 : TextStyles.bodyMedium;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Text(value, style: style.copyWith(color: valueColor)),
      ],
    );
  }
}

class PlaceOrderButton extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onPressed;

  const PlaceOrderButton({
    super.key,
    required this.isLoading,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        child: isLoading
            ? SizedBox(
                height: 20.r,
                width: 20.r,
                child: const CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.white,
                ),
              )
            : const Text('Place Order'),
      ),
    );
  }
}
