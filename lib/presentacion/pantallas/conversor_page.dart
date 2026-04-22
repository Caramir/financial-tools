import 'package:flutter/material.dart';
import 'dart:math';

class ConversorPage extends StatefulWidget {
  const ConversorPage({super.key});

  @override
  State<ConversorPage> createState() => _ConversorPageState();
}

class _ConversorPageState extends State<ConversorPage> {
  final _controller = TextEditingController();
  bool _mensualAAnual = true;
  double? _resultado;

  void _calcular() {
    final input = double.tryParse(_controller.text.replaceAll(',', '.'));
    if (input == null || input <= 0) return;

    setState(() {
      if (_mensualAAnual) {
        // Fórmula correcta: (1 + tasa_mensual)^12 - 1
        _resultado = (pow(1 + input / 100, 12) - 1) * 100;
      } else {
        // Fórmula inversa: (1 + tasa_anual)^(1/12) - 1
        _resultado = (pow(1 + input / 100, 1 / 12) - 1) * 100;
      }
    });
  }

  void _limpiar() {
    setState(() {
      _controller.clear();
      _resultado = null;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final tasaNominal = double.tryParse(_controller.text.replaceAll(',', '.'));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Conversor de tasas'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Selector de dirección
            const Text(
              'DIRECCIÓN',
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
                  icon: Icon(Icons.trending_up),
                  label: Text('Mensual → Anual'),
                ),
                ButtonSegment(
                  value: false,
                  icon: Icon(Icons.trending_down),
                  label: Text('Anual → Mensual'),
                ),
              ],
              selected: {_mensualAAnual},
              onSelectionChanged: (val) {
                setState(() {
                  _mensualAAnual = val.first;
                  _resultado = null;
                  _controller.clear();
                });
              },
            ),

            const SizedBox(height: 28),

            // Campo de entrada
            const Text(
              'TASA',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: _mensualAAnual ? 'Tasa mensual' : 'Tasa anual efectiva',
                hintText: 'Ej: 2',
                suffixText: '%',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.percent),
              ),
              onChanged: (_) {
                if (_resultado != null) {
                  setState(() => _resultado = null);
                }
              },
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
                    label: const Text('Calcular'),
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

            // Resultado
            if (_resultado != null && tasaNominal != null) ...[
              const Text(
                'RESULTADO',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5),
              ),
              const SizedBox(height: 10),

              // Tarjeta resultado principal
              Card(
                color: colorScheme.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _mensualAAnual
                            ? 'Tasa anual efectiva (EA)'
                            : 'Tasa mensual equivalente',
                        style: TextStyle(
                          color: colorScheme.onPrimaryContainer,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${_resultado!.toStringAsFixed(2)}%',
                        style: TextStyle(
                          color: colorScheme.onPrimaryContainer,
                          fontSize: 42,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Tarjeta explicación
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.info_outline, size: 16, color: colorScheme.primary),
                          const SizedBox(width: 6),
                          Text(
                            '¿Por qué no es ${(tasaNominal * (_mensualAAnual ? 12 : 1/12)).toStringAsFixed(2)}%?',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: colorScheme.primary,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _mensualAAnual
                            ? 'Multiplicar por 12 da la tasa nominal, pero no considera que los intereses de cada mes se reinvierten. La tasa efectiva anual incluye el efecto del interés compuesto.'
                            : 'Dividir por 12 da la tasa nominal mensual, pero la tasa mensual equivalente considera el interés compuesto correctamente.',
                        style: const TextStyle(fontSize: 13, height: 1.5),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          _mensualAAnual
                              ? '(1 + ${tasaNominal.toStringAsFixed(2)}%)¹² - 1 = ${_resultado!.toStringAsFixed(2)}%'
                              : '(1 + ${tasaNominal.toStringAsFixed(2)}%)^(1/12) - 1 = ${_resultado!.toStringAsFixed(2)}%',
                          style: TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 13,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}