import 'package:client/common/widgets/failure_view.dart';
import 'package:client/common/widgets/loading.dart';
import 'package:client/features/home/logic/cubit/home_cubit.dart';
import 'package:client/features/home/logic/cubit/home_state.dart';
import 'package:client/features/home/ui/widgets/home_success.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().loadHome();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            return state.when(
              initial: () => const SizedBox(),
              loading: () => const Center(child: Loading()),
              failure: (message) => FailureView(message: message),
              success: (categories, products) => HomeSuccess(
                categories: categories,
                products: products,
              ),
            );
          },
        ),
      ),
    );
  }
}


