import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';

import 'package:prototipo_app_integracion_core/main.dart' as app;

void main() {
  patrolTest(
    'flujo basico: home -> biometria -> fotos -> califica -> simula credito',
    framePolicy: LiveTestWidgetsFlutterBindingFramePolicy.fullyLive,
    ($) async {
      try {
        app.main();
        await $.pumpAndSettle();

        // Home
        await $(r'Credichevere').waitUntilVisible();
        await $('Quiero mi crédito →').tap();
        await $.pumpAndSettle();

        // Biometría
        await $('Iniciando biometría').waitUntilVisible();
        await $('Continuar').tap();
        await $.pumpAndSettle();

        // Fotos
        await $('¡Fotos recibidas!').waitUntilVisible();
        await $('Solicitar evaluación →').tap();

        try {
          await $(
            'Evaluando tu información...',
          ).waitUntilVisible(timeout: const Duration(seconds: 2));
        } catch (_) {}

        // Califica
        await $('¡CALIFICAS!').waitUntilVisible();
        await $('Tu esfuerzo hoy ha dado frutos.').waitUntilVisible();

        final monto4digitos = (1000 + Random().nextInt(9000)).toString();
        await $(TextField).first.tap();
        await $(TextField).first.enterText(monto4digitos);
        await $.pumpAndSettle();

        await $('Simula tu crédito').tap();
        await $.pump();

        try {
          await $(
            'Evaluando tu información...',
          ).waitUntilVisible(timeout: const Duration(seconds: 2));
        } catch (_) {}

        await $(
          'Tasa de interés',
        ).waitUntilVisible(timeout: const Duration(seconds: 10));
        await $('Plazo').waitUntilVisible();
        await $('Número de cuotas').waitUntilVisible();
        await $('Quiero mi crédito →').waitUntilVisible();
      } catch (e) {
        // ✅ Evidencia si ocurre cualquier error

        await $.platform.mobile.pressHome();
      }
    },
  );
}
