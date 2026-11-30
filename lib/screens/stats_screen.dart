
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key});

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  int entrenamientos = 0;
  int encestados = 0;
  int fallados = 0;
  int total = 0;
  double efectividad = 0;

  @override
  void initState() {
    super.initState();
    cargarEstadisticas();
  }

  Future<void> cargarEstadisticas() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> historial =
        prefs.getStringList('historial_entrenamientos') ?? [];

    int aciertos = 0;
    int errores = 0;

    for (String registro in historial) {
      final datos = jsonDecode(registro);

      aciertos += (datos['encestados'] as num).toInt();
      errores += (datos['fallados'] as num).toInt();
    }

    int cantidad = aciertos + errores;

    setState(() {
      entrenamientos = historial.length;
      encestados = aciertos;
      fallados = errores;
      total = cantidad;
      efectividad = cantidad > 0 ? (aciertos / cantidad) * 100 : 0;
    });
  }

  Widget crearTarjeta(String titulo, String valor, IconData icono) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Icon(
              icono,
              size: 35,
              color: const Color(0xFFFF6B1A),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titulo,
                    style: const TextStyle(fontSize: 15),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    valor,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis estadísticas'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          crearTarjeta(
            'Entrenamientos realizados',
            '$entrenamientos',
            Icons.calendar_month,
          ),
          crearTarjeta(
            'Total de tiros',
            '$total',
            Icons.sports_basketball,
          ),
          crearTarjeta(
            'Tiros encestados',
            '$encestados',
            Icons.check_circle,
          ),
          crearTarjeta(
            'Tiros fallados',
            '$fallados',
            Icons.cancel,
          ),
          crearTarjeta(
            'Efectividad general',
            '${efectividad.toStringAsFixed(1)}%',
            Icons.trending_up,
          ),
        ],
      ),
    );
  }
}
