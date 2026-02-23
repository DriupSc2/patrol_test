import 'package:flutter/material.dart';
import 'package:prototipo_app_integracion_core/BiometricScreen.dart';

// Patrol
import 'package:prototipo_app_integracion_core/integration_test_keys.dart';

const Color greenPrimary = Color(0xFF57B22E);
const Color greenDark = Color(0xFF3E8E1E);
const Color orangeAccent = Color(0xFFF7931E);
const Color textDark = Color(0xFF1E2A32);

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo (placeholder)
              Container(
                height: 140,
                width: 140,
                decoration: BoxDecoration(
                  color: greenPrimary,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Center(
                  child: Text(
                    'Credichevere',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              RichText(
                textAlign: TextAlign.center,
                text: const TextSpan(
                  style: TextStyle(
                    fontSize: 22,
                    color: textDark,
                    fontWeight: FontWeight.w600,
                  ),
                  children: [
                    TextSpan(text: 'Tu negocio merece crecer '),
                    TextSpan(
                      text: 'chévere',
                      style: TextStyle(color: greenPrimary),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Créditos de confianza para\nmicroemprendedores. Sin trámites difíciles.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 40),

              // Botón principal
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  key: keys.homePage.quieroMiCreditoButton,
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
                        builder: (_) => const BiometricScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    'Quiero mi crédito →',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Botón secundario
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: greenPrimary,
                  side: const BorderSide(color: greenPrimary),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  minimumSize: const Size(double.infinity, 52),
                ),
                onPressed: () {},
                child: const Text('Accede a tus créditos →'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
