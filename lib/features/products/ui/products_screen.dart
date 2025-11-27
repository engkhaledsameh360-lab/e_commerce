import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/dependency_injection.dart';
import '../data/repositories/products_repository.dart';
import '../logic/cubit/products_cubit.dart';
import '../logic/cubit/products_state.dart';
import 'widgets/product_grid_view.dart';

class ProductsScreen extends StatelessWidget {
  final String category;

  const ProductsScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          ProductsCubit(sl<ProductsRepository>())..fetchProductsByCategory(category),
      child: Scaffold(
        appBar: AppBar(
          title: Text(category),
        ),
        body: BlocBuilder<ProductsCubit, ProductsState>(
          builder: (context, state) {
            if (state is ProductsLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is ProductsLoaded) {
              return ProductGridView(products: state.products);
            } else if (state is ProductsError) {
              return Center(child: Text(state.message));
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}
