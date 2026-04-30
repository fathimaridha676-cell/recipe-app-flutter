import 'package:flutter/material.dart';
import 'package:my_app/helpers/http_actions.dart';

class Recipe {
  int id;
  String name;
  List<String> ingredients;
  List<String> instructions;
  int time;
  int calories;
  String image;
  List<String> mealType;
  String cuisine;
  int servings;
  int cookTimeMinutes;
  String difficulty;

  Recipe({
    required this.id,
    required this.name,
    required this.ingredients,
    required this.instructions,
    required this.time,
    required this.calories,
    required this.image,
    required this.mealType,
    required this.cuisine,
    required this.servings,
    required this.cookTimeMinutes,
    required this.difficulty,
  });
}

class RecipeProvider extends ChangeNotifier {
  List<Recipe> recipes = [];

  Future getRecipes() async {
    List data = await getFakeApi();

    recipes = data
        .map(
          (e) => Recipe(
            id: e['id'],
            name: e['name'],
            ingredients: List<String>.from(
              e['ingredients'],
            ), // e['ingredients'],
            instructions: List<String>.from(
              e['instructions'],
            ), //e['instructions'],
            time: e['cookTimeMinutes'],
            calories: e['caloriesPerServing'],
            image: e['image'],
            mealType: List<String>.from(e['mealType']),
            cuisine: e['cuisine'],
            servings: e['servings'],
            cookTimeMinutes: e['cookTimeMinutes'],
            difficulty: e['difficulty'],
          ),
        )
        .toList();

    notifyListeners();
  }

  List<Recipe> searchRecipes(String query) {
    return recipes.where((element) {
      return element.name.toLowerCase().contains(query);
    }).toList();
  }

  List<Recipe> filterByMealType(String mealType) {
    return recipes.where((element) {
      return element.mealType.any(
        (e) => e.toLowerCase() == mealType.toLowerCase(),
      );
    }).toList();
  }
}
