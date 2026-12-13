class MealDetail {
  final String id;
  final String name;
  final String image;
  final String category;
  final String instructions;
  final List<String> ingredients;
  final String youtube;

  MealDetail({
    required this.id,
    required this.name,
    required this.image,
    required this.category,
    required this.instructions,
    required this.ingredients,
    required this.youtube,
  });

  factory MealDetail.fromJson(Map<String, dynamic> data) {
    final List<String> ingredients = [];
    for (var i = 1; i <= 20; i++) {
      final ingredient = (data['strIngredient$i'] ?? '').toString().trim();
      final measure = (data['strMeasure$i'] ?? '').toString().trim();
      if (ingredient.isNotEmpty) {
        ingredients.add(measure.isEmpty ? ingredient : '$ingredient - $measure');
      }
    }

    return MealDetail(
      id: data['idMeal'],
      name: data['strMeal'],
      image: data['strMealThumb'],
      category: data['strCategory'] ?? '',
      instructions: data['strInstructions'] ?? '',
      ingredients: ingredients,
      youtube: data['strYoutube'] ?? '',
    );
  }
}
