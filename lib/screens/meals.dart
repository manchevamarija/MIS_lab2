import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/api_service.dart';
import '../widgets/meal_card.dart';

class MealsScreen extends StatefulWidget {
  const MealsScreen({super.key});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  final ApiService _apiService = ApiService();
  List<Meal> _meals = [];
  bool _isLoading = true;
  String _category = '';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_category.isEmpty) {
      _category = ModalRoute.of(context)!.settings.arguments as String;
      _loadMeals();
    }
  }

  void _loadMeals() async {
    final meals = await _apiService.getMealsByCategory(_category);
    setState(() {
      _meals = meals;
      _isLoading = false;
    });
  }

  void _searchMeals(String query) async {
    if (query.trim().isEmpty) {
      _loadMeals();
      return;
    }
    setState(() {
      _isLoading = true;
    });
    final meals = await _apiService.searchMeals(query.trim(), _category);
    setState(() {
      _meals = meals;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(_category),
        centerTitle: true,
        backgroundColor: const Color(0xFF1B2A41),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 16, 12, 6),
            child: TextField(
              onSubmitted: _searchMeals,
              decoration: InputDecoration(
                hintText: 'Пребарај јадење',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _meals.isEmpty
                ? const Center(child: Text('Нема пронајдени јадења'))
                : GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.8,
              ),
              itemCount: _meals.length,
              itemBuilder: (context, index) {
                return MealCard(meal: _meals[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
