import 'package:flutter/material.dart';
import 'package:my_app/screens/flash_screen.dart';
import 'package:my_app/screens/welcome_page.dart';
import 'package:provider/provider.dart';
import 'package:my_app/provider/recipe_provider.dart';
import 'package:my_app/screens/home_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => RecipeProvider())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: FlashScreen());
  }
}
