import 'package:flutter/material.dart';
import 'package:prototipo_app_integracion_core/CuentasCheveresScreen.dart';
import 'package:prototipo_app_integracion_core/FotosRecibidasScreen.dart';
import 'package:prototipo_app_integracion_core/integration_test_keys.dart';

const Color greenPrimary = Color(0xFF57B22E);
const Color greenDark = Color(0xFF3E8E1E);
const Color orangeAccent = Color(0xFFF7931E);
const Color textDark = Color(0xFF1E2A32);

class BiometricScreen extends StatelessWidget {
  const BiometricScreen({super.key});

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
              Icon(Icons.fingerprint, size: 96, color: greenPrimary),

              const SizedBox(height: 24),

              const Text(
                'Iniciando biometría',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: textDark,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Usaremos tu huella o rostro\npara validar tu identidad',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  key: keys.biometriaPage.continuarButton,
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
                        builder: (_) => const FotosRecibidasScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    'Continuar',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
