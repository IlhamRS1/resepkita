import 'package:flutter/material.dart';
import 'package:resepkita/screens/app_shell.dart';
import 'package:resepkita/theme/app_colors.dart';
import 'package:resepkita/theme/app_text_styles.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page?.toInt() ?? 0;
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _pageController,
                children: [
                  _buildOnboardingPage(
                    title: 'Temukan Resep Dari Bahan yang Kamu Punya',
                    subtitle:
                        'Scan atau input bahan makanan dan dapatkan rekomendasi resep terbaik untukmu',
                    ingredientIcons: [
                      Icons.emoji_nature,
                      Icons.circle,
                      Icons.circle,
                    ],
                    centerWidget: _buildBowlContainer(),
                  ),
                  _buildOnboardingPage(
                    title: 'Resep Personalisasi Untukmu',
                    subtitle:
                        'Dapatkan resep yang disesuaikan dengan preferensi dan kebutuhan dietmu',
                    ingredientIcons: [
                      Icons.favorite,
                      Icons.star,
                      Icons.cookie_outlined,
                    ],
                    centerWidget: _buildBowlContainer(),
                  ),
                  _buildOnboardingPage(
                    title: 'Masak dengan Mudah',
                    subtitle:
                        'Ikuti panduan langkah demi langkah dengan video dan gambar yang jelas',
                    ingredientIcons: [
                      Icons.video_camera_back,
                      Icons.image,
                      Icons.timer,
                    ],
                    centerWidget: _buildBowlContainer(),
                  ),
                ],
              ),
            ),
            // Pagination dots
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  3,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 6),
                    height: 8,
                    width: _currentPage == index ? 24 : 8,
                    decoration: BoxDecoration(
                      color: _currentPage == index
                          ? AppColors.primaryContainer
                          : AppColors.outlineVariant,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
            ),
            // Start button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: ElevatedButton(
                onPressed: () {
                  if (_currentPage < 2) {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  } else {
                    // Navigate to app shell
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (context) => const AppShell()),
                    );
                  }
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(_currentPage < 2 ? 'Lanjut' : 'Mulai'),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward, size: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOnboardingPage({
    required String title,
    required String subtitle,
    required List<IconData> ingredientIcons,
    required Widget centerWidget,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          const SizedBox(height: 32),
          // Ingredient items scattered around
          SizedBox(
            height: 120,
            child: Stack(
              children: [
                Positioned(
                  left: 0,
                  top: 0,
                  child: _buildIngredientCircle(ingredientIcons[0]),
                ),
                Positioned(
                  right: 0,
                  top: 20,
                  child: _buildIngredientCircle(ingredientIcons[1]),
                ),
                Positioned(
                  left: 20,
                  bottom: 0,
                  child: _buildIngredientCircle(ingredientIcons[2]),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Center widget (bowl image placeholder)
          Expanded(child: centerWidget),
          const SizedBox(height: 32),
          // Text content
          Column(
            children: [
              Text(
                title,
                textAlign: TextAlign.center,
                style: AppTextStyles.headlineLarge.copyWith(
                  color: AppColors.onSurface,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildIngredientCircle(IconData icon) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.surfaceContainerLow,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            offset: const Offset(0, 4),
            blurRadius: 12,
          ),
        ],
      ),
      child: Icon(icon, size: 40, color: AppColors.primaryContainer),
    );
  }

  Widget _buildBowlContainer() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: AppColors.surfaceContainer,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            offset: const Offset(0, 4),
            blurRadius: 12,
          ),
        ],
      ),
      child: Center(
        child: Icon(
          Icons.restaurant,
          size: 120,
          color: AppColors.primaryContainer.withOpacity(0.3),
        ),
      ),
    );
  }
}
