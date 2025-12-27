import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ApiService {
  static const base = "https://fakestoreapi.com/products";

  static Future<List<ProductModel>> getProducts() async {
    final res = await http.get(Uri.parse(base));
    final data = jsonDecode(res.body);
    return List<ProductModel>.from(data.map((e) => ProductModel.fromJson(e)));
  }

  static Future<List<String>> getCategories() async {
    final res = await http.get(Uri.parse("$base/categories"));
    return List<String>.from(jsonDecode(res.body));
  }

  static Future<List<ProductModel>> getPaginated(int page) async {
    final res = await http.get(Uri.parse("$base?limit=10&page=$page"));
    final data = jsonDecode(res.body);
    return List<ProductModel>.from(data.map((e) => ProductModel.fromJson(e)));
  }
}
