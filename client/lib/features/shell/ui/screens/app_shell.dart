import 'package:client/core/di/dependency_injection.dart';
import 'package:client/core/theme/app_colors.dart';
import 'package:client/features/cart/ui/screens/cart_screen.dart';
import 'package:client/features/home/logic/cubit/home_cubit.dart';
import 'package:client/features/home/ui/screens/home_screen.dart';
import 'package:client/features/order/logic/cubit/orders_cubit.dart';
import 'package:client/features/order/ui/screens/orders_screen.dart';
import 'package:client/features/wishlist/ui/screens/wishlist_screen.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;

  Widget _getCurrentScreen() {
    switch (_currentIndex) {
      case 0:
        return BlocProvider(
          create: (_) => getIt<HomeCubit>(),
          child: const HomeScreen(),
        );
        
      case 1:
        return const WishlistScreen();
      case 2:
        return BlocProvider(
          create: (_) => getIt<OrdersCubit>(),
          child: const OrdersScreen(),
        );
      case 3:
        return const CartScreen();
      default:
        return const SizedBox();
    }
  }

  void _onTap(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: _getCurrentScreen(),
        bottomNavigationBar: CurvedNavigationBar(
          height: 65.h,
          color: AppColors.primary,
          backgroundColor: AppColors.offWhite,
          index: _currentIndex,
          items: const [
            Icon(Icons.home, color: AppColors.offWhite),
            Icon(Icons.favorite, color: AppColors.offWhite),
            Icon(Icons.list_alt, color: AppColors.offWhite),
            Icon(Icons.shopping_cart, color: AppColors.offWhite),
          ],
          onTap: _onTap,
        ),
      ),
    );
  }
}
