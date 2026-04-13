import 'package:client/common/models/order_model.dart';
import 'package:client/common/widgets/empty_view.dart';
import 'package:client/common/widgets/failure_view.dart';
import 'package:client/common/widgets/loading.dart';
import 'package:client/features/order/logic/cubit/orders_cubit.dart';
import 'package:client/features/order/logic/cubit/orders_state.dart';
import 'package:flutter/material.dart';
import 'package:client/core/theme/app_colors.dart';
import 'package:client/core/theme/text_styles.dart';
import 'package:client/core/helper/spacing.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  @override
  void initState() {
    super.initState();
    context.read<OrdersCubit>().getOrders();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Orders',
        ),
      ),
      body: BlocBuilder<OrdersCubit, OrdersState>(
        builder: (context, state) {
          return state.when(
            initial: () => const SizedBox(),
            loading: () => const Loading(),
            failure: (message) => FailureView(message: message),
            loaded: (orders) {
              if (orders.isEmpty) {
                return const EmptyView(
                  icon: Icons.shopping_bag_outlined,
                  title: 'No orders yet',
                  description: 'Your orders will appear here',
                );
              }
              return ListView.separated(
                padding: EdgeInsets.all(16.r),
                itemCount: orders.length,
                separatorBuilder: (_, _) => verticalSpace(12),
                itemBuilder: (context, index) {
                  return OrderCard(order: orders[index]);
                },
              );
            },
          );
        },
      ),
    );
  }
}

class OrderCard extends StatelessWidget {
  final OrderModel order;
  const OrderCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final id = order.id;
    final shortId = id.length >= 8 ? id.substring(0, 8) : id;
    final totalPrice = order.totalPrice.toStringAsFixed(2);
    return Card(
      color: AppColors.white,
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(16.r),
      ),

      child: Padding(
        padding: EdgeInsets.all(16.0.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Order #$shortId',
                  style: TextStyles.heading5,
                ),
                Text(
                  order.status,
                  style: TextStyles.bodyLarge.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            verticalSpace(8),
            Row(
              children: [
                Text(
                  'totalPrice: ',
                  style: TextStyles.heading5,
                ),
                Text(
                  totalPrice,
                  style: TextStyles.heading5.copyWith(color: AppColors.primary),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
