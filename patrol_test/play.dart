import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';

import 'package:prototipo_app_integracion_core/main.dart' as app;
import 'package:prototipo_app_integracion_core/integration_test_keys.dart';

void main() {
  patrolTest(
    'flujo basico: home -> biometria -> fotos -> califica -> simula credito',
    framePolicy: LiveTestWidgetsFlutterBindingFramePolicy.fullyLive,
    ($) async {
      app.main();
      await $.pumpAndSettle();

      // HOME -> tap "Quiero mi crédito"
      final homeQuieroCredito = $(keys.homePage.quieroMiCreditoButton);
      await homeQuieroCredito.waitUntilVisible();
      await homeQuieroCredito.tap();
      await $.pumpAndSettle();

      // BIOMETRIA -> tap "Continuar"
      final biometriaContinuar = $(keys.biometriaPage.continuarButton);
      await biometriaContinuar.waitUntilVisible();
      await biometriaContinuar.tap();
      await $.pumpAndSettle();

      // FOTOS (Éxito) -> tap "Solicitar evaluación"
      final fotosSolicitarEvaluacion = $(
        keys.exitoFotosPage.solicitarEvaluacionButton,
      );
      await fotosSolicitarEvaluacion.waitUntilVisible();
      await fotosSolicitarEvaluacion.tap();
      await $.pumpAndSettle();

      // CALIFICA / SIMULA CREDITO -> enter amount
      final montoField = $(keys.simulaCreditoPage.montoDeseadoButton);
      await montoField.waitUntilVisible();

      final monto4digitos = (1000 + Random().nextInt(9000)).toString();
      await montoField.tap();
      await montoField.enterText(monto4digitos);
      await $.pumpAndSettle();

      // CALIFICA / SIMULA CREDITO -> tap "Simular"
      final simularBtn = $(keys.simulaCreditoPage.simularButton);
      await simularBtn.waitUntilVisible();
      await simularBtn.tap();
      await $.pumpAndSettle();

      // RESULTADOS:
      // You currently DON'T have keys for the result labels,
      // so we can only assert "navigation happened" in a key-driven way
      // if you add at least one key on the results screen.
      //
      // Recommended minimal: add a key for any stable widget on results page:
      // e.g. Key('resultadosScreen') on Scaffold or a top title Text.
      //
      // For now, we stop here as "happy path" up to clicking Simular.
    },
  );
}
