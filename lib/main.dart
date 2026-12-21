import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/tagihan_provider.dart';
import 'screens/main_screen.dart';
import 'theme/app_colors.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => TagihanProvider()..muatTagihan(),
      child: const CatatBayarApp(),
    ),
  );
}

class CatatBayarApp extends StatelessWidget {
  const CatatBayarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CatatBayar',
      debugShowCheckedModeBanner: false,
            theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.teal,
          secondary: AppColors.amber,
        ),
        scaffoldBackgroundColor: AppColors.krem,
      ),
      home: const MainScreen(),
    );
  }
}