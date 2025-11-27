class ApiConstants {
  static const String baseUrl = 'https://dummyjson.com';

  static const String categories = '/products/category-list';
  static String productsByCategory(String category) =>
      '/products/category/$category';
}
