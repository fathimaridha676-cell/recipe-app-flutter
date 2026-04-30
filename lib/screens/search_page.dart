import 'package:flutter/material.dart';
import 'package:my_app/provider/recipe_provider.dart';
import 'package:my_app/screens/recipe_page.dart';
import 'package:my_app/screens/search_view.dart';
import 'package:my_app/screens/view_all.dart';
import 'package:provider/provider.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RecipeProvider>().getRecipes();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<RecipeProvider>(
        builder: (context, provider, child) {
          if (provider.recipes.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),

            child: ListView(
              children: [
                const SizedBox(height: 50),

                /// HEADER
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),

                    const Text(
                      "Search Recipes",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Icon(Icons.restaurant_menu),
                  ],
                ),

                const SizedBox(height: 25),

                const Text(
                  "Find your perfect dish",
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),

                const SizedBox(height: 20),

                /// SEARCH FIELD
                TextField(
                  controller: searchController,

                  decoration: InputDecoration(
                    hintText: "Search recipes...",
                    prefixIcon: const Icon(Icons.search),

                    suffixIcon: IconButton(
                      icon: const Icon(Icons.arrow_forward),
                      onPressed: () {
                        if (searchController.text.isEmpty) return;

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                SearchView(query: searchController.text),
                          ),
                        );
                      },
                    ),

                    filled: true,
                    fillColor: Colors.grey.shade100,

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                /// CATEGORY BUTTONS
                SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      categoryButton("Breakfast"),
                      categoryButton("Lunch"),
                      categoryButton("Dinner"),
                      categoryButton("Dessert"),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                /// RECIPE COUNT
                Text(
                  "7 Recipes",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                /// RECIPE LIST
                SizedBox(
                  height: 400,

                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,

                    itemCount: 7,

                    itemBuilder: (context, index) {
                      final recipe = provider.recipes[index];

                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => RecipePage(recipe: recipe),
                            ),
                          );
                        },

                        child: Padding(
                          padding: const EdgeInsets.only(right: 15),

                          child: Container(
                            width: 250,

                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),

                              image: DecorationImage(
                                image: NetworkImage(recipe.image),
                                fit: BoxFit.cover,
                              ),
                            ),

                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),

                                gradient: LinearGradient(
                                  colors: [
                                    Colors.black.withOpacity(0.7),
                                    Colors.transparent,
                                  ],
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                ),
                              ),

                              child: Padding(
                                padding: const EdgeInsets.all(15),

                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.end,

                                  children: [
                                    Text(
                                      recipe.name,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(height: 10),

                                    Row(
                                      children: [
                                        infoChip(
                                          "${recipe.time} min",
                                          Icons.timer,
                                        ),

                                        const SizedBox(width: 10),

                                        infoChip(
                                          "${recipe.calories} cal",
                                          Icons.local_fire_department,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  /// CATEGORY BUTTON
  Widget categoryButton(String mealType) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),

      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),

        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ViewAll(mealType: mealType),
            ),
          );
        },

        child: Text(mealType),
      ),
    );
  }

  /// SMALL INFO CHIP
  Widget infoChip(String text, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.black),

          const SizedBox(width: 5),

          Text(text, style: const TextStyle(color: Colors.black)),
        ],
      ),
    );
  }
}
