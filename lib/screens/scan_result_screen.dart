import 'package:flutter/material.dart';
import 'package:resepkita/models/recipe_repository.dart';
import 'package:resepkita/screens/recipe_detail_screen.dart';
import 'package:resepkita/theme/app_colors.dart';
import 'package:resepkita/theme/app_text_styles.dart';
import 'package:resepkita/widgets/recipe_list_item.dart';

class ScanResultScreen extends StatelessWidget {
  final List<String> ingredients;

  const ScanResultScreen({super.key, required this.ingredients});

  @override
  Widget build(BuildContext context) {
    final recipes = RecipeRepository().searchRecipesByIngredients(ingredients);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Hasil Resep',
          style: AppTextStyles.headlineMedium.copyWith(
            color: AppColors.onSurface,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            color: AppColors.onSurface,
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Filter belum tersedia')),
              );
            },
          ),
        ],
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ditemukan ${recipes.length} resep',
              style: AppTextStyles.headlineSmall.copyWith(
                color: AppColors.onSurface,
              ),
            ),
            const SizedBox(height: 16),
            if (ingredients.isNotEmpty) ...[
              Text(
                'Bahan Terdeteksi',
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: ingredients.map((ingredient) {
                  return Chip(
                    label: Text(ingredient),
                    backgroundColor: AppColors.surfaceContainerLow,
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
            ],
            Expanded(
              child: recipes.isEmpty
                  ? Center(
                      child: Text(
                        'Tidak ditemukan resep untuk bahan ini.',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    )
                  : ListView.separated(
                      physics: const BouncingScrollPhysics(),
                      itemCount: recipes.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        final recipe = recipes[index];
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
          ],
        ),
      ),
    );
  }
}
