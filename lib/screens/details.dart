import 'package:flutter/material.dart';
import '../models/meal_detail.dart';
import '../services/api_service.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  final ApiService _apiService = ApiService();
  MealDetail? _meal;
  String _id = '';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_id.isEmpty) {
      _id = ModalRoute.of(context)!.settings.arguments as String;
      _loadMeal();
    }
  }

  void _loadMeal() async {
    final meal = await _apiService.getMealDetail(_id);
    setState(() {
      _meal = meal;
    });
  }

  Widget _section(String title, Widget child) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final meal = _meal;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Рецепт'),
        centerTitle: true,
        backgroundColor: const Color(0xFF1B2A41),
        foregroundColor: Colors.white,
      ),
      body: meal == null
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              meal.image,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 16),
            Text(
              meal.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1B2A41),
              ),
            ),
            const SizedBox(height: 4),
            Text(meal.category,
                style: TextStyle(color: Colors.grey.shade600)),
            const SizedBox(height: 16),
            _section(
              'Состојки',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: meal.ingredients
                    .map((item) => Padding(
                  padding:
                  const EdgeInsets.symmetric(vertical: 3),
                  child: Text('• $item'),
                ))
                    .toList(),
              ),
            ),
            _section(
              'Инструкции',
              Text(meal.instructions,
                  style: const TextStyle(height: 1.5)),
            ),
            if (meal.youtube.isNotEmpty)
              _section(
                'YouTube',
                SelectableText(
                  meal.youtube,
                  style: const TextStyle(color: Colors.blue),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
