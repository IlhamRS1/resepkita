import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resepkita/providers/ingredient_provider.dart';
import 'package:resepkita/screens/splash_screen.dart';
import 'package:resepkita/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => IngredientProvider())],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'ResepKita',
        theme: AppTheme.lightTheme(),
        home: const SplashScreen(),
      ),
    );
  }
}
