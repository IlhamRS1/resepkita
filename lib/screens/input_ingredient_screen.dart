import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resepkita/providers/ingredient_provider.dart';
import 'package:resepkita/screens/scan_result_screen.dart';
import 'package:resepkita/theme/app_colors.dart';
import 'package:resepkita/theme/app_text_styles.dart';

class InputIngredientScreen extends StatefulWidget {
  const InputIngredientScreen({super.key});

  @override
  State<InputIngredientScreen> createState() => _InputIngredientScreenState();
}

class _InputIngredientScreenState extends State<InputIngredientScreen> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.onSurface),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Input Bahan',
          style: AppTextStyles.headlineMedium.copyWith(
            color: AppColors.primaryContainer,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: AppColors.onSurface),
            onPressed: () {},
          ),
        ],
      ),
      body: Consumer<IngredientProvider>(
        builder: (context, provider, child) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                Form(
                  key: _formKey,
                  child: Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _controller,
                          decoration: InputDecoration(
                            hintText: 'Masukkan bahan...',
                            hintStyle: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.outlineVariant,
                            ),
                            filled: true,
                            fillColor: AppColors.surfaceContainerLow,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: const BorderSide(
                                color: AppColors.outline,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: const BorderSide(
                                color: AppColors.outlineVariant,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Nama bahan tidak boleh kosong';
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      SizedBox(
                        width: 120,
                        height: 56,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryContainer,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          onPressed: provider.isLoading
                              ? null
                              : () {
                                  if (_formKey.currentState?.validate() ??
                                      false) {
                                    provider.addIngredient(
                                      _controller.text.trim(),
                                    );
                                    _controller.clear();
                                  }
                                },
                          child: Text(
                            'Tambah',
                            style: AppTextStyles.bodyLarge.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                Text(
                  'Bahan Anda',
                  style: AppTextStyles.headlineSmall.copyWith(
                    color: AppColors.onSurface,
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: provider.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : provider.ingredients.isEmpty
                      ? Center(
                          child: Text(
                            'Belum ada bahan yang ditambahkan.',
                            style: AppTextStyles.bodyLarge.copyWith(
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        )
                      : ListView.separated(
                          itemCount: provider.ingredients.length,
                          separatorBuilder: (context, index) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final ingredient = provider.ingredients[index];
                            return _IngredientCard(
                              ingredient: ingredient,
                              onDelete: () =>
                                  provider.deleteIngredient(ingredient.id!),
                            );
                          },
                        ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryContainer,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: provider.ingredients.isEmpty
                        ? null
                        : () {
                            final ingredientNames = provider.ingredients
                                .map((ing) => ing.name)
                                .toList();
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => ScanResultScreen(
                                  ingredients: ingredientNames,
                                ),
                              ),
                            );
                          },
                    child: Text(
                      'Cari Resep',
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _IngredientCard extends StatelessWidget {
  final dynamic ingredient;
  final VoidCallback onDelete;

  const _IngredientCard({required this.ingredient, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        leading: CircleAvatar(
          radius: 24,
          backgroundColor: AppColors.surfaceContainerLow,
          child: Text(
            ingredient.name[0].toUpperCase(),
            style: AppTextStyles.headlineSmall.copyWith(
              color: AppColors.primaryContainer,
            ),
          ),
        ),
        title: Text(
          ingredient.name,
          style: AppTextStyles.bodyLarge.copyWith(
            color: AppColors.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline),
          color: AppColors.onSurfaceVariant,
          onPressed: onDelete,
        ),
      ),
    );
  }
}
