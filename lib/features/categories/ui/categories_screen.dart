import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/dependency_injection.dart';
import '../../../core/routing/routes.dart';
import '../../categories/logic/cubit/categories_cubit.dart';
import '../../categories/logic/cubit/categories_state.dart';
import '../../categories/data/repositories/categories_repository.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CategoriesCubit(sl<CategoriesRepository>())..fetchCategories(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Categories'),
        ),
        body: BlocBuilder<CategoriesCubit, CategoriesState>(
          builder: (context, state) {
            if (state is CategoriesLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is CategoriesLoaded) {
              final categories = state.categories;

              return ListView.separated(
                itemCount: categories.length,
                separatorBuilder: (_, __) => const Divider(height: 0),
                itemBuilder: (context, index) {
                  final category = categories[index];

                  return ListTile(
                    title: Text(category),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        Routes.products,
                        arguments: category,
                      );
                    },
                  );
                },
              );
            } else if (state is CategoriesError) {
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
