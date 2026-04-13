import 'package:client/common/models/product_model.dart';
import 'package:client/common/widgets/empty_view.dart';
import 'package:client/common/widgets/failure_view.dart';
import 'package:client/common/widgets/loading.dart';
import 'package:client/common/widgets/products_grid.dart';
import 'package:client/core/helper/spacing.dart';
import 'package:client/core/theme/app_colors.dart';
import 'package:client/core/theme/text_styles.dart';
import 'package:client/features/search/logic/cubit/search_cubit.dart';
import 'package:client/features/search/logic/cubit/search_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _performSearch(String query) {
    if (query.trim().isEmpty) return;
    context.read<SearchCubit>().search(query.trim());
  }

  void _clearSearch() {
    _searchController.clear();
    context.read<SearchCubit>().reset();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            size: 21.r,
            color: AppColors.white,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0.r),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.r),
              child: TextField(
                controller: _searchController,
                textInputAction: TextInputAction.search,
                onSubmitted: _performSearch,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Search products',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: _clearSearch,
                        )
                      : null,
                ),
              ),
            ),
            Expanded(child: SearchResults(controller: _searchController)),
          ],
        ),
      ),
    );
  }
}

class SearchResults extends StatelessWidget {
  final TextEditingController controller;

  const SearchResults({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchCubit, SearchState>(
      builder: (context, state) {
        return state.when(
          initial: () => const EmptyView(
            icon: Icons.search_rounded,
            title: 'Search for products',
            description: 'Type to find what you\'re looking for',
          ),
          loading: () => const Center(child: Loading()),
          success: (products) => products.isEmpty
              ? EmptyView(
                  icon: Icons.search_off_rounded,
                  title: 'No results for "${controller.text}"',
                )
              : _ResultsList(products: products, query: controller.text),
          failure: (message) => FailureView(message: message),
        );
      },
    );
  }
}

class _ResultsList extends StatelessWidget {
  final List<ProductModel> products;
  final String query;

  const _ResultsList({required this.products, required this.query});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        verticalSpace(10),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.r),
          child: Text(
            '${products.length} results found',
            style: TextStyles.bodyMedium,
          ),
        ),
        verticalSpace(8),
        ProductsGrid(
          products: products,
          physics: const NeverScrollableScrollPhysics(),
        ),
      ],
    );
  }
}
