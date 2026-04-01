import 'package:flutter/material.dart';

class Bitola extends StatefulWidget {
  @override
  State<Bitola> createState() => _BitolaState();
}

class _BitolaState extends State<Bitola> {
  double corrente = 0;
  double distancia = 0;

  double r110 = 0;
  double r220 = 0;

  void calcular() {
    setState(() {
      r110 = (2 * corrente * distancia) / 294.64;
      r220 = (2 * corrente * distancia) / 510.4;
    });

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Resultado"),
        content: Text(
          "110V: ${r110.toStringAsFixed(2)} mm²\n"
          "220V: ${r220.toStringAsFixed(2)} mm²",
        ),
      ),
    );
  }

  InputDecoration campo(String texto) {
    return InputDecoration(
      labelText: texto,
      border: OutlineInputBorder(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calculadora de Bitola"),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              decoration: campo("Corrente (A)"),
              onChanged: (v) => corrente = double.parse(v),
            ),
            SizedBox(height: 15),
            TextField(
              decoration: campo("Distância (m)"),
              onChanged: (v) => distancia = double.parse(v),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: calcular,
              child: Text("Calcular"),
            ),
            SizedBox(height: 20),
            Text("110V: ${r110.toStringAsFixed(2)}"),
            Text("220V: ${r220.toStringAsFixed(2)}"),
          ],
        ),
      ),
    );
  }
}