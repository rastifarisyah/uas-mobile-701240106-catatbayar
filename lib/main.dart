import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/tagihan_provider.dart';
import 'screens/main_screen.dart';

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
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const MainScreen(),
    );
  }
}