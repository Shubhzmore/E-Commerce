import '../data/models/product_model.dart';

class ProductState {
  final bool loading;
  final bool loadMoreLoading;
  final List<ProductModel> products;
  final List<ProductModel> filtered;
  final List<String> categories;
  final String? error;

  ProductState({
    required this.loading,
    required this.loadMoreLoading,
    required this.products,
    required this.filtered,
    required this.categories,
    this.error,
  });

  factory ProductState.initial() => ProductState(
    loading: true,
    loadMoreLoading: false,
    products: [],
    filtered: [],
    categories: [],
  );

  ProductState copyWith({
    bool? loading,
    bool? loadMoreLoading,
    List<ProductModel>? products,
    List<ProductModel>? filtered,
    List<String>? categories,
    String? error,
  }) {
    return ProductState(
      loading: loading ?? this.loading,
      loadMoreLoading: loadMoreLoading ?? this.loadMoreLoading,
      products: products ?? this.products,
      filtered: filtered ?? this.filtered,
      categories: categories ?? this.categories,
      error: error ?? this.error,
    );
  }
}
