import 'package:resepkita/models/recipe.dart';

class RecipeRepository {
  static final RecipeRepository _instance = RecipeRepository._internal();

  factory RecipeRepository() {
    return _instance;
  }

  RecipeRepository._internal();

  // Mock data for categories
  final List<Category> categories = [
    Category(id: '1', name: 'Makanan Berat', iconPath: 'assets/icons/food.png'),
    Category(id: '2', name: 'Minuman', iconPath: 'assets/icons/drink.png'),
    Category(id: '3', name: 'Dessert', iconPath: 'assets/icons/dessert.png'),
    Category(id: '4', name: 'Cemilan', iconPath: 'assets/icons/snack.png'),
  ];

  // Mock data for recommended recipes
  final List<Recipe> recommendedRecipes = [
    Recipe(
      id: '1',
      title: 'Nasi Goreng Spesial',
      description: 'Nasi goreng dengan telur dan sayuran segar',
      imageUrl: 'assets/images/nasi_goreng.jpg',
      duration: 30,
      rating: 4.8,
      difficulty: 'Mudah',
      servings: 2,
      tags: ['Populer', 'Tradisional'],
      ingredients: [
        '2 piring nasi putih',
        '1 butir telur',
        '2 siung bawang putih',
        '3 siung bawang merah',
        '1 buah cabai merah',
        '1 batang daun bawang',
      ],
      steps: [
        'Panaskan minyak, tumis bawang putih dan bawang merah.',
        'Masukkan telur lalu orak-arik hingga matang.',
        'Tambahkan nasi dan bumbu, aduk rata.',
        'Masukkan daun bawang dan sajikan hangat.',
      ],
    ),
    Recipe(
      id: '2',
      title: 'Ayam Kecap',
      description: 'Ayam berkuah empuk dengan kecap manis',
      imageUrl: 'assets/images/ayam_kecap.jpg',
      duration: 45,
      rating: 4.6,
      difficulty: 'Mudah',
      servings: 4,
      tags: ['Pedas', 'Rumahan'],
      ingredients: [
        '500g ayam potong',
        '4 siung bawang putih',
        '3 sdm kecap manis',
        '2 sdm saus sambal',
      ],
      steps: [
        'Tumis bawang putih hingga harum.',
        'Masukkan ayam dan masak hingga berubah warna.',
        'Tambahkan kecap manis dan saus sambal.',
        'Masak hingga bumbu meresap dan sajikan.',
      ],
    ),
  ];

  // Mock data for latest recipes
  final List<Recipe> latestRecipes = [
    Recipe(
      id: '3',
      title: 'Soto Ayam Lamongan',
      description: 'Sajian kuah kuning hangat dengan daging ayam',
      imageUrl: 'assets/images/soto_ayam.jpg',
      duration: 60,
      rating: 4.7,
      difficulty: 'Mudah',
      servings: 4,
      tags: ['Kuah', 'Tradisional'],
      ingredients: [
        '500g ayam',
        '2 liter air',
        '4 siung bawang putih',
        '3 siung bawang merah',
        '2 batang sereh',
      ],
      steps: [
        'Rebus ayam dengan bumbu hingga empuk.',
        'Tumis bumbu halus lalu masukkan ke kaldu.',
        'Tambahkan sereh dan masak sampai harum.',
        'Sajikan dengan jeruk nipis dan bawang goreng.',
      ],
    ),
    Recipe(
      id: '4',
      title: 'Sate Ayam Madura',
      description: 'Daging ayam empuk dengan bumbu kacang',
      imageUrl: 'assets/images/sate_ayam.jpg',
      duration: 90,
      rating: 4.5,
      difficulty: 'Menengah',
      servings: 4,
      tags: ['BBQ', 'Pesta'],
      ingredients: [
        '500g daging ayam cincang',
        '50ml kecap manis',
        '2 sdm minyak goreng',
        '3 sdm bumbu kacang',
      ],
      steps: [
        'Campur ayam dengan kecap dan bumbu.',
        'Tusuk daging ke tusuk sate.',
        'Bakar hingga matang sambil dioles bumbu.',
        'Sajikan dengan sambal kacang.',
      ],
    ),
  ];

  // Getters
  List<Category> getCategories() => categories;
  List<Recipe> getRecommendedRecipes() => recommendedRecipes;
  List<Recipe> getLatestRecipes() => latestRecipes;

  List<Recipe> getFavoriteRecipes() {
    return [
      ...recommendedRecipes,
      ...latestRecipes,
    ].where((recipe) => recipe.isFavorite).toList();
  }

  void toggleFavoriteStatus(String recipeId) {
    for (final recipe in [...recommendedRecipes, ...latestRecipes]) {
      if (recipe.id == recipeId) {
        recipe.isFavorite = !recipe.isFavorite;
        break;
      }
    }
  }

  List<Recipe> searchRecipesByIngredients(List<String> ingredients) {
    final lowerIngredients = ingredients.map((e) => e.toLowerCase()).toSet();

    return [...recommendedRecipes, ...latestRecipes].where((recipe) {
      final content = '${recipe.title} ${recipe.description}'.toLowerCase();
      return lowerIngredients.any((ingredient) => content.contains(ingredient));
    }).toList();
  }
}
