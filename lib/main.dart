import 'package:flutter/material.dart';
import 'screens/home.dart';
import 'screens/meals.dart';
import 'screens/details.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Meal Recipes',
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/meals': (context) => const MealsScreen(),
        '/details': (context) => const DetailsScreen(),
      },
    );
  }
}