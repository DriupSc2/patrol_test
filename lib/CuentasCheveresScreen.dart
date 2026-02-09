
import 'package:flutter/material.dart';
import 'package:prototipo_app_integracion_core/CalificaScreen.dart';


const Color greenPrimary = Color(0xFF57B22E);
const Color greenDark = Color(0xFF3E8E1E);
const Color orangeAccent = Color(0xFFF7931E);
const Color textDark = Color(0xFF1E2A32);

class EvaluacionLoadingScreen extends StatefulWidget {
  const EvaluacionLoadingScreen({super.key});

  @override
  State<EvaluacionLoadingScreen> createState() =>
      _EvaluacionLoadingScreenState();
}

class _EvaluacionLoadingScreenState extends State<EvaluacionLoadingScreen> {
  @override
  void initState() {
    super.initState();
    _simularEvaluacion();
  }

  Future<void> _simularEvaluacion() async {
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const CalificaScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(color: greenPrimary),
            SizedBox(height: 16),
            Text('Evaluando tu información...'),
          ],
        ),
      ),
    );
  }
}
