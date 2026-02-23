import 'package:flutter/material.dart';
import 'package:prototipo_app_integracion_core/integration_test_keys.dart';

const Color greenPrimary = Color(0xFF57B22E);
const Color greenDark = Color(0xFF3E8E1E);
const Color orangeAccent = Color(0xFFF7931E);
const Color textDark = Color(0xFF1E2A32);
double montoAprobadoPreview = 8000;

enum CalificaState { formulario, loading, resultado }

class SimulacionCreditoResponse {
  final double montoAprobado;
  final double tasaInteresAnual;
  final int plazoMeses;
  final double cuotaMensual;
  final int numeroCuotas;

  SimulacionCreditoResponse({
    required this.montoAprobado,
    required this.tasaInteresAnual,
    required this.plazoMeses,
    required this.cuotaMensual,
    required this.numeroCuotas,
  });
}

class CreditoService {
  static Future<SimulacionCreditoResponse> simularCredito({
    required double montoDeseado,
    required int plazosAnios,
  }) async {
    await Future.delayed(const Duration(seconds: 2));

    return SimulacionCreditoResponse(
      montoAprobado: montoDeseado,
      tasaInteresAnual: 18,
      plazoMeses: plazosAnios * 12,
      cuotaMensual: 732,
      numeroCuotas: plazosAnios * 12,
    );
  }
}

class CalificaScreen extends StatefulWidget {
  const CalificaScreen({super.key});

  @override
  State<CalificaScreen> createState() => _CalificaScreenState();
}

class _CalificaScreenState extends State<CalificaScreen> {
  CalificaState state = CalificaState.formulario;

  final TextEditingController montoController = TextEditingController();
  String plazoSeleccionado = '1 año';

  SimulacionCreditoResponse? resultado;

  Future<void> simularCredito() async {
    setState(() => state = CalificaState.loading);

    resultado = await CreditoService.simularCredito(
      montoDeseado: double.tryParse(montoController.text) ?? 0,
      plazosAnios: int.parse(plazoSeleccionado[0]),
    );

    setState(() => state = CalificaState.resultado);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: BackButton(
          key: keys.simulaCreditoPage.atrasButton,
          color: Colors.black,
        ),
        actions: [TextButton(onPressed: () {}, child: const Text('Ayuda'))],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    switch (state) {
      case CalificaState.formulario:
        return _formulario();
      case CalificaState.loading:
        return _loading();
      case CalificaState.resultado:
        return _resultado();
    }
  }

  Widget _formulario() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Icon(Icons.check_circle, size: 72, color: greenPrimary),
          const SizedBox(height: 8),

          const Text(
            '¡CALIFICAS!',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Tu esfuerzo hoy ha dado frutos.',
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 24),

          // ✅ MONTO APROBADO (ARRIBA)
          _greenCard(
            'Monto aprobado',
            'S/ ${montoAprobadoPreview.toStringAsFixed(0)}',
          ),

          const SizedBox(height: 20),

          // Monto deseado
          TextField(
            key: keys.simulaCreditoPage.montoDeseadoButton,
            controller: montoController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Monto deseado',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 16),

          // Número de plazos
          DropdownButtonFormField<String>(
            key: keys.simulaCreditoPage.numeroPlazosButton,
            value: plazoSeleccionado,
            items: const [
              DropdownMenuItem(value: '1 año', child: Text('1 año')),
              DropdownMenuItem(value: '2 años', child: Text('2 años')),
              DropdownMenuItem(value: '3 años', child: Text('3 años')),
            ],
            onChanged: (v) => setState(() => plazoSeleccionado = v!),
            decoration: const InputDecoration(
              labelText: 'Número de plazos',
              border: OutlineInputBorder(),
            ),
          ),

          const Spacer(),

          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              key: keys.simulaCreditoPage.simularButton,
              style: ElevatedButton.styleFrom(
                backgroundColor: greenPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: simularCredito,
              child: const Text('Simula tu crédito'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _loading() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(color: greenPrimary),
          SizedBox(height: 16),
          Text('Evaluando tu información...'),
        ],
      ),
    );
  }

  Widget _resultado() {
    final data = resultado!;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Icon(Icons.check_circle, size: 72, color: greenPrimary),
          const SizedBox(height: 8),
          const Text(
            '¡CALIFICAS!',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const Text(
            'Tu esfuerzo hoy ha dado frutos.',
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 24),

          _greenCard(
            'Monto aprobado',
            'S/ ${data.montoAprobado.toStringAsFixed(0)}',
          ),

          const SizedBox(height: 16),

          _info('Tasa de interés', '${data.tasaInteresAnual}% anual'),
          _info('Plazo', '${data.plazoMeses} meses'),
          _info(
            'Cuota mensual est.',
            'S/ ${data.cuotaMensual}',
            valueColor: Colors.red,
          ),
          _info('Número de cuotas', '${data.numeroCuotas}'),

          const SizedBox(height: 24),

          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: greenPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: () {},
              child: const Text('Quiero mi crédito →'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _greenCard(String title, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: greenPrimary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.white70)),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _info(String label, String value, {Color valueColor = Colors.black}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(
            value,
            style: TextStyle(fontWeight: FontWeight.bold, color: valueColor),
          ),
        ],
      ),
    );
  }
}
