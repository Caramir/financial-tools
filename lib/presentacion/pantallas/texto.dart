
import 'package:flutter/material.dart';

class IngresoTexto extends StatefulWidget {
  const IngresoTexto({super.key});

  @override
  State<IngresoTexto> createState() => _IngresoTextoState();
}

class _IngresoTextoState extends State<IngresoTexto> {
  final TextEditingController _controller = TextEditingController();
  String textoIngresado = "";

  void mostrarTexto() {
    setState(() {
      textoIngresado = _controller.text;
    });
  }

  void limpiarTexto() {
    setState(() {
      _controller.clear();
      textoIngresado = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ingreso de Texto")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Ingrese algo",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

}