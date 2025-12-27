import 'package:hive/hive.dart';

class HiveCache {
  static final box = Hive.box("favourites");
  static Future<void> saveFav(int id) => box.put(id, true);
  static Future<void> removeFav(int id) => box.delete(id);
  static bool isFav(int id) => box.containsKey(id);
  static Future<void> saveProducts(List list) => box.put("products", list);
  static List getCachedProducts() => List.from(box.get("products") ?? []);
}
