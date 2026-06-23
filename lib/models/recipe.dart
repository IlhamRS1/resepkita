class Recipe {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final int duration; // in minutes
  final double rating;
  final String difficulty;
  final int servings;
  final List<String> ingredients;
  final List<String> tags;
  final List<String> steps;
  bool isFavorite;

  Recipe({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.duration,
    required this.rating,
    required this.difficulty,
    required this.servings,
    required this.ingredients,
    required this.tags,
    required this.steps,
    this.isFavorite = false,
  });
}

class Category {
  final String id;
  final String name;
  final String iconPath;

  Category({required this.id, required this.name, required this.iconPath});
}
