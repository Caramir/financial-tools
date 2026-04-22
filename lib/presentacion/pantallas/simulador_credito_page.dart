import 'package:flutter/material.dart';
import 'dart:math';

class SimuladorCreditoPage extends StatefulWidget {
  const SimuladorCreditoPage({super.key});

  @override
  State<SimuladorCreditoPage> createState() => _SimuladorCreditoPageState();
}

class _SimuladorCreditoPageState extends State<SimuladorCreditoPage> {
  final _montoController = TextEditingController();
  final _tasaController = TextEditingController();
  final _plazoController = TextEditingController();

  bool _tasaMensual = true; // true = mensual, false = anual
  Map<String, double>? _resultado;

  void _calcular() {
    final monto = double.tryParse(_montoController.text.replaceAll(',', '.'));
    final tasa = double.tryParse(_tasaController.text.replaceAll(',', '.'));
    final plazo = int.tryParse(_plazoController.text);

    if (monto == null || tasa == null || plazo == null) return;
    if (monto <= 0 || tasa <= 0 || plazo <= 0) return;

    // Convertir tasa a mensual si viene anual
    double tasaMensual;
    if (_tasaMensual) {
      tasaMensual = tasa / 100;
    } else {
      // Convertir EA a mensual: (1 + EA)^(1/12) - 1
      tasaMensual = pow(1 + tasa / 100, 1 / 12) - 1;
    }

    // Fórmula cuota fija: M * i * (1+i)^n / ((1+i)^n - 1)
    final potencia = pow(1 + tasaMensual, plazo);
    final cuota = monto * tasaMensual * potencia / (potencia - 1);
    final totalPagar = cuota * plazo;
    final totalIntereses = totalPagar - monto;

    setState(() {
      _resultado = {
        'cuota': cuota,
        'totalPagar': totalPagar,
        'totalIntereses': totalIntereses,
        'monto': monto,
        'tasaMensualUsada': tasaMensual * 100,
      };
    });
  }

  void _limpiar() {
    setState(() {
      _montoController.clear();
      _tasaController.clear();
      _plazoController.clear();
      _resultado = null;
    });
  }

  @override
  void dispose() {
    _montoController.dispose();
    _tasaController.dispose();
    _plazoController.dispose();
    super.dispose();
  }

  String _formatearPesos(double valor) {
    final partes = valor.toStringAsFixed(0).split('');
    final buffer = StringBuffer();
    int contador = 0;
    for (int i = partes.length - 1; i >= 0; i--) {
      if (contador > 0 && contador % 3 == 0) buffer.write('.');
      buffer.write(partes[i]);
      contador++;
    }
    return '\$${buffer.toString().split('').reversed.join()}';
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Simulador de crédito'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Monto
            const Text(
              'MONTO DEL CRÉDITO',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _montoController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Monto a pedir',
                hintText: 'Ej: 5000000',
                prefixText: '\$ ',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.attach_money),
              ),
              onChanged: (_) => setState(() => _resultado = null),
            ),

            const SizedBox(height: 24),

            // Tasa
            const Text(
              'TASA DE INTERÉS',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5),
            ),
            const SizedBox(height: 10),
            SegmentedButton<bool>(
              style: const ButtonStyle(
                visualDensity: VisualDensity(vertical: 1),
              ),
              segments: const [
                ButtonSegment(
                  value: true,
                  label: Text('Mensual'),
                ),
                ButtonSegment(
                  value: false,
                  label: Text('Anual efectiva'),
                ),
              ],
              selected: {_tasaMensual},
              onSelectionChanged: (val) {
                setState(() {
                  _tasaMensual = val.first;
                  _resultado = null;
                  _tasaController.clear();
                });
              },
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _tasaController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: _tasaMensual ? 'Tasa mensual' : 'Tasa anual efectiva',
                hintText: _tasaMensual ? 'Ej: 2' : 'Ej: 26.82',
                suffixText: '%',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.percent),
              ),
              onChanged: (_) => setState(() => _resultado = null),
            ),

            const SizedBox(height: 24),

            // Plazo
            const Text(
              'PLAZO',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _plazoController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Número de meses',
                hintText: 'Ej: 24',
                suffixText: 'meses',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.calendar_month),
              ),
              onChanged: (_) => setState(() => _resultado = null),
              onSubmitted: (_) => _calcular(),
            ),

            const SizedBox(height: 16),

            // Botones
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _calcular,
                    icon: const Icon(Icons.calculate),
                    label: const Text('Simular'),
                  ),
                ),
                const SizedBox(width: 12),
                OutlinedButton.icon(
                  onPressed: _limpiar,
                  icon: const Icon(Icons.clear),
                  label: const Text('Limpiar'),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Resultados
            if (_resultado != null) ...[
              const Text(
                'RESUMEN DEL CRÉDITO',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5),
              ),
              const SizedBox(height: 10),

              // Cuota mensual — destacada
              Card(
                color: colorScheme.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Cuota mensual aproximada',
                        style: TextStyle(
                          color: colorScheme.onPrimaryContainer,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _formatearPesos(_resultado!['cuota']!),
                        style: TextStyle(
                          color: colorScheme.onPrimaryContainer,
                          fontSize: 42,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Tasa mensual usada: ${_resultado!['tasaMensualUsada']!.toStringAsFixed(4)}%',
                        style: TextStyle(
                          color: colorScheme.onPrimaryContainer.withOpacity(0.7),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Desglose
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Column(
                    children: [
                      _FilaResumen(
                        icono: Icons.download,
                        color: Colors.blue,
                        label: 'Total solicitado',
                        valor: _formatearPesos(_resultado!['monto']!),
                      ),
                      const Divider(height: 1, indent: 16, endIndent: 16),
                      _FilaResumen(
                        icono: Icons.trending_up,
                        color: Colors.orange,
                        label: 'Total de intereses',
                        valor: _formatearPesos(_resultado!['totalIntereses']!),
                      ),
                      const Divider(height: 1, indent: 16, endIndent: 16),
                      _FilaResumen(
                        icono: Icons.upload,
                        color: Colors.red,
                        label: 'Total a pagar',
                        valor: _formatearPesos(_resultado!['totalPagar']!),
                        negrita: true,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Nota de advertencia
              Card(
                color: colorScheme.errorContainer.withOpacity(0.4),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.warning_amber_rounded,
                          color: colorScheme.error, size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Recuerda que este valor es aproximado ya que no tiene en cuenta valores como seguros incluidos, comisiones u otros cobros adicionales del crédito.',
                          style: TextStyle(
                            fontSize: 12,
                            height: 1.5,
                            color: colorScheme.onErrorContainer,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ],
        ),
      ),
    );
  }
}

class _FilaResumen extends StatelessWidget {
  final IconData icono;
  final Color color;
  final String label;
  final String valor;
  final bool negrita;

  const _FilaResumen({
    required this.icono,
    required this.color,
    required this.label,
    required this.valor,
    this.negrita = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icono, color: color),
      title: Text(label),
      trailing: Text(
        valor,
        style: TextStyle(
          fontWeight: negrita ? FontWeight.bold : FontWeight.normal,
          fontSize: negrita ? 16 : 14,
        ),
      ),
    );
  }
}