import 'package:flutter/material.dart';
import 'package:resepkita/models/recipe_repository.dart';
import 'package:resepkita/screens/camera_screen.dart';
import 'package:resepkita/screens/input_ingredient_screen.dart';
import 'package:resepkita/screens/profile_screen.dart';
import 'package:resepkita/theme/app_colors.dart';
import 'package:resepkita/theme/app_text_styles.dart';
import 'package:resepkita/screens/recipe_detail_screen.dart';
import 'package:resepkita/widgets/action_button.dart';
import 'package:resepkita/widgets/category_chip.dart';
import 'package:resepkita/widgets/recipe_card.dart';
import 'package:resepkita/widgets/recipe_list_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _recipeRepository = RecipeRepository();
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final padding = isMobile ? 20.0 : 32.0;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: padding,
                  vertical: 16,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const ProfileScreen(),
                          ),
                        );
                      },
                      child: Icon(
                        Icons.menu,
                        color: AppColors.onSurface,
                        size: 28,
                      ),
                    ),
                    Text(
                      'ResepKita',
                      style: AppTextStyles.headlineMedium.copyWith(
                        color: AppColors.primaryContainer,
                      ),
                    ),
                    Icon(
                      Icons.notifications_outlined,
                      color: AppColors.onSurface,
                      size: 28,
                    ),
                  ],
                ),
              ),

              // Greeting
              Padding(
                padding: EdgeInsets.symmetric(horizontal: padding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hai, Selamat datang!',
                      style: AppTextStyles.headlineLarge.copyWith(
                        color: AppColors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Cari inspirasi memasak hari ini.',
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Search Bar
              Padding(
                padding: EdgeInsets.symmetric(horizontal: padding),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Cari resep makanan...',
                    hintStyle: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.outlineVariant,
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: AppColors.outline,
                      size: 24,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: AppColors.outlineVariant,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: AppColors.outlineVariant,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: AppColors.primaryContainer,
                        width: 2,
                      ),
                    ),
                    filled: true,
                    fillColor: AppColors.surfaceContainerLow,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Action Buttons
              Padding(
                padding: EdgeInsets.symmetric(horizontal: padding),
                child: Row(
                  children: [
                    ActionButton(
                      title: 'Scan Bahan',
                      subtitle: 'Gunakan kamera',
                      icon: Icons.photo_camera,
                      backgroundColor: AppColors.primaryContainer,
                      foregroundColor: Colors.white,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const CameraScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 16),
                    ActionButton(
                      title: 'Input Bahan',
                      subtitle: 'Input manual',
                      icon: Icons.add_circle_outline,
                      backgroundColor: AppColors.secondary,
                      foregroundColor: Colors.white,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const InputIngredientScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Categories
              Padding(
                padding: EdgeInsets.symmetric(horizontal: padding),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Kategori',
                      style: AppTextStyles.headlineSmall.copyWith(
                        color: AppColors.onSurface,
                      ),
                    ),
                    Text(
                      'Lihat semua',
                      style: AppTextStyles.labelMedium.copyWith(
                        color: AppColors.primaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 100,
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(horizontal: padding),
                  scrollDirection: Axis.horizontal,
                  itemCount: _recipeRepository.getCategories().length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 16),
                  itemBuilder: (context, index) {
                    final category = _recipeRepository.getCategories()[index];
                    final icons = [
                      Icons.restaurant,
                      Icons.local_cafe,
                      Icons.cake,
                      Icons.lunch_dining,
                    ];
                    return CategoryChip(
                      name: category.name,
                      icon: icons[index],
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Kategori: ${category.name}')),
                        );
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 32),

              // Recommendations
              Padding(
                padding: EdgeInsets.symmetric(horizontal: padding),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Rekomendasi Untukmu',
                      style: AppTextStyles.headlineSmall.copyWith(
                        color: AppColors.onSurface,
                      ),
                    ),
                    Text(
                      'Lihat semua',
                      style: AppTextStyles.labelMedium.copyWith(
                        color: AppColors.primaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 260,
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(horizontal: padding),
                  scrollDirection: Axis.horizontal,
                  itemCount: _recipeRepository.getRecommendedRecipes().length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 16),
                  itemBuilder: (context, index) {
                    final recipe = _recipeRepository
                        .getRecommendedRecipes()[index];
                    return SizedBox(
                      width: 160,
                      child: RecipeCard(
                        recipe: recipe,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) =>
                                  RecipeDetailScreen(recipe: recipe),
                            ),
                          );
                        },
                        onFavoriteTap: () {
                          setState(() {
                            recipe.isFavorite = !recipe.isFavorite;
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                recipe.isFavorite
                                    ? '${recipe.title} ditambahkan ke favorit'
                                    : '${recipe.title} dihapus dari favorit',
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 32),

              // Latest Recipes
              Padding(
                padding: EdgeInsets.symmetric(horizontal: padding),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Terbaru',
                      style: AppTextStyles.headlineSmall.copyWith(
                        color: AppColors.onSurface,
                      ),
                    ),
                    Text(
                      'Lihat semua',
                      style: AppTextStyles.labelMedium.copyWith(
                        color: AppColors.primaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: padding),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _recipeRepository.getLatestRecipes().length,
                  itemBuilder: (context, index) {
                    final recipe = _recipeRepository.getLatestRecipes()[index];
                    return RecipeListItem(
                      recipe: recipe,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) =>
                                RecipeDetailScreen(recipe: recipe),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
