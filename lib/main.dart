// =============================================================
// main.dart
// アプリの入口です。テーマ（色）を決めて、お絵描き画面を表示します。
// =============================================================

import 'package:flutter/material.dart';

import 'app/paint_screen.dart';

void main() {
  runApp(const PaintApp());
}

class PaintApp extends StatelessWidget {
  const PaintApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'お絵描きソフト',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
      ),
      home: const PaintScreen(),
    );
  }
}
