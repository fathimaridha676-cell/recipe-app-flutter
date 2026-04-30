import 'package:flutter/material.dart';
import 'package:my_app/provider/recipe_provider.dart';
import 'package:my_app/screens/recipe_page.dart';
import 'package:my_app/screens/search_page.dart';
import 'package:my_app/screens/view_all.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();

    /// safer provider call
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RecipeProvider>().getRecipes();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<RecipeProvider>(
        builder: (context, provider, child) {
          /// Loading UI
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
                    const Expanded(
                      child: Text(
                        "Discover Delicious Recipes",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    IconButton(
                      icon: const Icon(Icons.search),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SearchPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 5),

                const Text(
                  "Get ready to embark on a culinary journey. All handpicked for you!",
                  style: TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 20),

                /// CATEGORY BUTTONS
                SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      buildCategoryButton("Breakfast"),
                      buildCategoryButton("Lunch"),
                      buildCategoryButton("Dinner"),
                      buildCategoryButton("Dessert"),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                /// RECIPE LIST
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 3,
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
                        padding: const EdgeInsets.only(bottom: 20),

                        child: Container(
                          height: 230,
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
                              padding: const EdgeInsets.all(20),

                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.end,

                                children: [
                                  /// Recipe Name
                                  Text(
                                    recipe.name,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 10),

                                  Row(
                                    children: [
                                      buildInfoChip(
                                        "${recipe.time} mins",
                                        Icons.timer,
                                      ),

                                      const SizedBox(width: 10),

                                      buildInfoChip(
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
              ],
            ),
          );
        },
      ),
    );
  }

  /// CATEGORY BUTTON
  Widget buildCategoryButton(String mealType) {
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
  Widget buildInfoChip(String text, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),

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
