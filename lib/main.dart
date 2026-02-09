import 'package:flutter/material.dart';
import 'package:prototipo_app_integracion_core/HomeScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Credichèvre',
      home: const HomeScreen(),
    );
  }
}
