abstract class ProductEvent {}

class LoadProducts extends ProductEvent {}

class LoadMoreProducts extends ProductEvent {}

class SearchProducts extends ProductEvent {
  final String query;
  SearchProducts(this.query);
}

class FilterProducts extends ProductEvent {
  final String? category;
  FilterProducts(this.category);
}
