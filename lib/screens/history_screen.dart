
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<Map<String, dynamic>> historial = [];
  bool cargando = true;

  @override
  void initState() {
    super.initState();
    cargarHistorial();
  }

  Future<void> cargarHistorial() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> datos =
        prefs.getStringList('historial_entrenamientos') ?? [];

    setState(() {
      historial = datos.map((dato) {
        return Map<String, dynamic>.from(jsonDecode(dato));
      }).toList().reversed.toList();

      cargando = false;
    });
  }

  Future<void> eliminarEntrenamiento(int index) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> datos =
        prefs.getStringList('historial_entrenamientos') ?? [];

    int indiceOriginal = datos.length - 1 - index;

    if (indiceOriginal >= 0 && indiceOriginal < datos.length) {
      datos.removeAt(indiceOriginal);

      await prefs.setStringList(
        'historial_entrenamientos',
        datos,
      );

      await cargarHistorial();
    }
  }

  String formatoFecha(String fecha) {
    DateTime fechaConvertida = DateTime.parse(fecha);

    return '${fechaConvertida.day}/${fechaConvertida.month}/${fechaConvertida.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Historial'),
      ),
      body: cargando
          ? const Center(child: CircularProgressIndicator())
          : historial.isEmpty
              ? const Center(
                  child: Text(
                    'Todavía no tienes entrenamientos guardados.',
                    textAlign: TextAlign.center,
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: historial.length,
                  itemBuilder: (context, index) {
                    final entrenamiento = historial[index];

                    return Card(
                      color: const Color(0xFF1E1E1E),
                      margin: const EdgeInsets.only(bottom: 15),
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'ENTRENAMIENTO',
                                  style: TextStyle(
                                    color: Color(0xFFFF6B1A),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    eliminarEntrenamiento(index);
                                  },
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: Colors.redAccent,
                                  ),
                                ),
                              ],
                            ),

                            Text(
                              formatoFecha(entrenamiento['fecha']),
                              style: const TextStyle(
                                color: Colors.white60,
                              ),
                            ),

                            const SizedBox(height: 15),

                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Encestados: ${entrenamiento['encestados']}',
                                  style: const TextStyle(
                                    color: Colors.green,
                                  ),
                                ),
                                Text(
                                  'Fallados: ${entrenamiento['fallados']}',
                                  style: const TextStyle(
                                    color: Colors.redAccent,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 12),

                            Text(
                              'Total de tiros: ${entrenamiento['total']}',
                            ),

                            const SizedBox(height: 8),

                            Text(
                              'Efectividad: ${(entrenamiento['efectividad'] as num).toStringAsFixed(1)}%',
                              style: const TextStyle(
                                color: Color(0xFFFF6B1A),
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
