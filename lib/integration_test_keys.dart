import 'package:flutter/foundation.dart';

class SimulaCreditoPageKeys {
  final montoDeseadoButton = const Key('montoDeseadoButton');
  final numeroPlazosButton = const Key('numeroPlazosButton');
  final simularButton = const Key('simularButton');
  final atrasButton = const Key('atrasButton');
}

class ExitoFotosPageKeys {
  final solicitarEvaluacionButton = const Key('solicitarEvaluacionButton');
}

class BiometriaPageKeys {
  final continuarButton = const Key('continuarButton');
}

class HomePageKeys {
  final quieroMiCreditoButton = const Key('quieroMiCreditoButton');
}

class Keys {
  final simulaCreditoPage = SimulaCreditoPageKeys();
  final exitoFotosPage = ExitoFotosPageKeys();
  final biometriaPage = BiometriaPageKeys();
  final homePage = HomePageKeys();
}

final keys = Keys();
