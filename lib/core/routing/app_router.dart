import 'package:flutter/material.dart';
import '../../features/categories/ui/categories_screen.dart';
import '../../features/products/ui/products_screen.dart';
import 'routes.dart';

class AppRouter {
  Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.categories:
        return MaterialPageRoute(
          builder: (_) => const CategoriesScreen(),
        );

      case Routes.products:
        final category = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => ProductsScreen(category: category),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Route not found')),
          ),
        );
    }
  }
}
