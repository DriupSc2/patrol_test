import 'package:flutter/material.dart';
import 'package:prototipo_app_integracion_core/CuentasCheveresScreen.dart';
import 'package:prototipo_app_integracion_core/integration_test_keys.dart';

const Color greenPrimary = Color(0xFF57B22E);
const Color greenDark = Color(0xFF3E8E1E);
const Color orangeAccent = Color(0xFFF7931E);
const Color textDark = Color(0xFF1E2A32);

class FotosRecibidasScreen extends StatelessWidget {
  const FotosRecibidasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 72,
                width: 72,
                decoration: BoxDecoration(
                  color: greenPrimary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: Colors.white, size: 36),
              ),
              const SizedBox(height: 24),
              const Text(
                'CrediChévere',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                '¡Fotos recibidas!',
                style: TextStyle(color: Colors.grey),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  key: keys.exitoFotosPage.solicitarEvaluacionButton,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: greenPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const EvaluacionLoadingScreen(),
                      ),
                    );
                  },
                  child: const Text('Solicitar evaluación →'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
