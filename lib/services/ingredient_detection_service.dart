// Mock ingredient detection service
class IngredientDetectionService {
  static final IngredientDetectionService _instance =
      IngredientDetectionService._internal();

  factory IngredientDetectionService() {
    return _instance;
  }

  IngredientDetectionService._internal();

  // Mock detected ingredients (in real app, this would be ML model output)
  final List<String> mockIngredients = [
    'Telur',
    'Tomat',
    'Bawang Putih',
    'Bawang Merah',
    'Cabai',
    'Daging Sapi',
    'Ayam',
    'Beras',
    'Minyak Goreng',
    'Garam',
  ];

  List<String> detectedIngredients = [];

  /// Simulate ingredient detection from image
  Future<List<String>> detectIngredients(String imagePath) async {
    // Simulate API call delay
    await Future.delayed(const Duration(milliseconds: 500));

    // Return random 2-3 mock ingredients
    detectedIngredients.clear();
    mockIngredients.shuffle();
    detectedIngredients.addAll(mockIngredients.take(2));
    return detectedIngredients;
  }

  /// Add ingredient manually
  void addIngredient(String ingredient) {
    if (!detectedIngredients.contains(ingredient)) {
      detectedIngredients.add(ingredient);
    }
  }

  /// Remove ingredient
  void removeIngredient(String ingredient) {
    detectedIngredients.remove(ingredient);
  }

  /// Get all detected ingredients
  List<String> getDetectedIngredients() => detectedIngredients;

  /// Clear detected ingredients
  void clearDetectedIngredients() {
    detectedIngredients.clear();
  }
}
