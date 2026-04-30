import 'package:flutter/material.dart';
import 'package:my_app/provider/recipe_provider.dart';
import 'package:provider/provider.dart';

class RecipePage extends StatefulWidget {
  final Recipe recipe;

  const RecipePage({super.key, required this.recipe});

  @override
  State<RecipePage> createState() => _RecipePageState();
}

class _RecipePageState extends State<RecipePage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RecipeProvider>().getRecipes();
    });
  }

  @override
  Widget build(BuildContext context) {
    final recipe = widget.recipe;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              /// RECIPE IMAGE
              Stack(
                children: [
                  Container(
                    height: 260,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(recipe.image),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  /// BACK BUTTON
                  Positioned(
                    top: 10,
                    left: 10,
                    child: CircleAvatar(
                      backgroundColor: Colors.black54,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ),
                ],
              ),

              /// CONTENT
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),

                  child: ListView(
                    children: [
                      const SizedBox(height: 15),

                      /// TITLE
                      Text(
                        recipe.name,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      /// INFO CHIPS
                      Row(
                        children: [
                          infoChip("${recipe.time} min", Icons.timer),
                          const SizedBox(width: 10),
                          infoChip(
                            "${recipe.calories} cal",
                            Icons.local_fire_department,
                          ),
                          const SizedBox(width: 10),
                          infoChip("${recipe.servings} servings", Icons.people),
                        ],
                      ),

                      const SizedBox(height: 20),

                      /// TAB BAR
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(30),
                        ),

                        child: TabBar(
                          labelColor: Colors.white,
                          unselectedLabelColor: Colors.black,
                          indicator: BoxDecoration(
                            color: Colors.orange,
                            borderRadius: BorderRadius.circular(30),
                          ),

                          tabs: const [
                            Tab(text: "Ingredients"),
                            Tab(text: "Steps"),
                            Tab(text: "Details"),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      /// TAB VIEW
                      SizedBox(
                        height: 350,

                        child: TabBarView(
                          children: [
                            /// INGREDIENTS
                            buildCard(
                              ListView.builder(
                                itemCount: recipe.ingredients.length,
                                itemBuilder: (context, index) {
                                  return ListTile(
                                    leading: const Icon(
                                      Icons.check_circle,
                                      color: Colors.green,
                                    ),
                                    title: Text(recipe.ingredients[index]),
                                  );
                                },
                              ),
                            ),

                            /// STEPS
                            buildCard(
                              ListView.builder(
                                itemCount: recipe.instructions.length,
                                itemBuilder: (context, index) {
                                  return ListTile(
                                    leading: CircleAvatar(
                                      radius: 12,
                                      child: Text("${index + 1}"),
                                    ),
                                    title: Text(recipe.instructions[index]),
                                  );
                                },
                              ),
                            ),

                            /// DETAILS
                            buildCard(
                              Padding(
                                padding: const EdgeInsets.all(15),

                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    detailText("Cuisine", recipe.cuisine),
                                    detailText(
                                      "Prep Time",
                                      "${recipe.time} min",
                                    ),
                                    detailText(
                                      "Cook Time",
                                      "${recipe.cookTimeMinutes} min",
                                    ),
                                    detailText(
                                      "Calories",
                                      "${recipe.calories}",
                                    ),
                                    detailText("Difficulty", recipe.difficulty),
                                    detailText(
                                      "Servings",
                                      "${recipe.servings}",
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// INFO CHIP
  Widget infoChip(String text, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),

      decoration: BoxDecoration(
        color: Colors.orange.shade100,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.orange),
          const SizedBox(width: 5),
          Text(text),
        ],
      ),
    );
  }

  /// CARD CONTAINER
  Widget buildCard(Widget child) {
    return Container(
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 248, 241, 244),
        borderRadius: BorderRadius.circular(20),
      ),
      child: child,
    );
  }

  /// DETAIL TEXT
  Widget detailText(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text("$title: $value", style: const TextStyle(fontSize: 16)),
    );
  }
}
