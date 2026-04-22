import 'package:flutter/material.dart';
import 'package:financial_tools/presentacion/pantallas/conversor_page.dart';
import 'package:financial_tools/presentacion/pantallas/simulador_credito_page.dart';


class CalculadorasPage extends StatelessWidget {
  const CalculadorasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Herramientas Financieras'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 8),
          const Text(
            'CALCULADORAS',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.percent),
              title: const Text('Conversor de tasas'),
              subtitle: const Text('Mensual ↔ Anual efectiva'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ConversorPage()),
                );
              },
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.account_balance),
              title: const Text('Simulador de crédito'),
              subtitle: const Text('Cuota, intereses y total a pagar'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SimuladorCreditoPage()),
              ),
            ),
          ),
        ],
      ),
    );
  }
}