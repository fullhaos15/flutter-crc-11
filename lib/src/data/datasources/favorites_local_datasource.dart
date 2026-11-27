import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:clean_shop/constants/storage_keys.dart';
import 'package:clean_shop/core/error/exceptions.dart';
import 'package:clean_shop/models/product_model.dart';

abstract class FavoritesLocalDataSource {
  Future<List<ProductModel>> getFavorites();
  Future<void> addFavorite(ProductModel product);
  Future<void> removeFavorite(int id);
}

class FavoritesLocalDataSourceImpl implements FavoritesLocalDataSource {
  FavoritesLocalDataSourceImpl(this.prefs);

  final SharedPreferences prefs;

  @override
  Future<List<ProductModel>> getFavorites() async {
    try {
      final raw = prefs.getStringList(StorageKeys.favoriteProducts) ?? [];
      return raw
          .map((s) =>
              ProductModel.fromJson(jsonDecode(s) as Map<String, dynamic>))
          .toList();
    } catch (_) {
      throw const CacheException();
    }
  }

  @override
  Future<void> addFavorite(ProductModel product) async {
    final items = await getFavorites();
    items.removeWhere((e) => e.id == product.id);
    items.add(product);
    await _save(items);
  }

  @override
  Future<void> removeFavorite(int id) async {
    final items = await getFavorites();
    items.removeWhere((e) => e.id == id);
    await _save(items);
  }

  Future<void> _save(List<ProductModel> items) async {
    final ok = await prefs.setStringList(
      StorageKeys.favoriteProducts,
      items.map((e) => jsonEncode(e.toJson())).toList(),
    );
    if (!ok) throw const CacheException();
  }
}
