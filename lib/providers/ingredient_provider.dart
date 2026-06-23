import 'package:flutter/material.dart';
import 'package:resepkita/data/ingredient_database.dart';
import 'package:resepkita/data/ingredient_model.dart';

class IngredientProvider extends ChangeNotifier {
  final IngredientDatabase _database = IngredientDatabase();

  List<Ingredient> _ingredients = [];
  List<Ingredient> get ingredients => _ingredients;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  IngredientProvider() {
    loadIngredients();
  }

  Future<void> loadIngredients() async {
    _isLoading = true;
    notifyListeners();

    _ingredients = await _database.getIngredients();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addIngredient(String name) async {
    final ingredient = Ingredient(name: name);
    await _database.insertIngredient(ingredient);
    await loadIngredients();
  }

  Future<void> deleteIngredient(int id) async {
    await _database.deleteIngredient(id);
    await loadIngredients();
  }

  Future<void> clearIngredients() async {
    await _database.clearAllIngredients();
    await loadIngredients();
  }
}
