import 'package:flutter_bloc/flutter_bloc.dart';
import 'product_event.dart';
import 'product_state.dart';
import '../data/services/api_service.dart';
import '../data/local/hive_cache.dart';
import '../data/models/product_model.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  int page = 1;

  ProductBloc() : super(ProductState.initial()) {
    on<LoadProducts>((event, emit) async {
      emit(state.copyWith(loading: true, error: null));
      try {
        final items = await ApiService.getProducts();
        HiveCache.saveProducts(items);
        final cats = await ApiService.getCategories();
        emit(
          state.copyWith(
            loading: false,
            products: items,
            filtered: items,
            categories: cats,
            error: null,
          ),
        );
      } catch (e) {
        // Load cached products offline
        final cached = HiveCache.getCachedProducts();
        final cachedProducts = cached
            .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
            .toList();
        emit(
          state.copyWith(
            loading: false,
            products: cachedProducts,
            filtered: cachedProducts,
            error: cachedProducts.isEmpty ? "No Internet" : null,
          ),
        );
      }
    });

    on<LoadMoreProducts>((event, emit) async {
      emit(state.copyWith(loadMoreLoading: true));
      try {
        page++;
        final more = await ApiService.getPaginated(page);
        emit(
          state.copyWith(
            loadMoreLoading: false,
            products: [...state.products, ...more],
            filtered: [...state.products, ...more],
          ),
        );
      } catch (e) {
        // On error, don't load more, just stop loading indicator
        page--; // Revert page increment on error
        emit(state.copyWith(loadMoreLoading: false));
      }
    });

    on<SearchProducts>((event, emit) {
      final search = state.products
          .where(
            (p) => p.title.toLowerCase().contains(event.query.toLowerCase()),
          )
          .toList();
      emit(state.copyWith(filtered: search));
    });

    on<FilterProducts>((event, emit) {
      if (event.category == null) {
        emit(state.copyWith(filtered: state.products));
      } else {
        final f = state.products
            .where((p) => p.category == event.category)
            .toList();
        emit(state.copyWith(filtered: f));
      }
    });
  }
}
