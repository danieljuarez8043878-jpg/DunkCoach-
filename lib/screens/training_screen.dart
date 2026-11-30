
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TrainingScreen extends StatefulWidget {
  const TrainingScreen({super.key});

  @override
  State<TrainingScreen> createState() => _TrainingScreenState();
}

class _TrainingScreenState extends State<TrainingScreen> {
  int encestados = 0;
  int fallados = 0;

  final TextEditingController encestadosController =
      TextEditingController();

  final TextEditingController falladosController =
      TextEditingController();

  int get total => encestados + fallados;

  double get efectividad {
    if (total == 0) return 0;
    return (encestados / total) * 100;
  }

  // Registrar tiros durante el entrenamiento
  void registrarTiro(bool encesto) {
    setState(() {
      if (encesto) {
        encestados++;
      } else {
        fallados++;
      }
    });
  }

  // Registrar resultados manualmente
  void guardarRegistroManual() {
    int nuevosEncestados =
        int.tryParse(encestadosController.text) ?? 0;

    int nuevosFallados =
        int.tryParse(falladosController.text) ?? 0;

    if (nuevosEncestados < 0 || nuevosFallados < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Introduce cantidades válidas'),
        ),
      );
      return;
    }

    setState(() {
      encestados += nuevosEncestados;
      fallados += nuevosFallados;
    });

    encestadosController.clear();
    falladosController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Resultados actualizados'),
      ),
    );
  }

  // Guardar entrenamiento en el teléfono
  Future<void> guardarEntrenamiento() async {
    if (total == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Primero registra algunos tiros'),
        ),
      );
      return;
    }

    final prefs = await SharedPreferences.getInstance();

    List<String> historial =
        prefs.getStringList('historial_entrenamientos') ?? [];

    Map<String, dynamic> entrenamiento = {
      'fecha': DateTime.now().toIso8601String(),
      'encestados': encestados,
      'fallados': fallados,
      'total': total,
      'efectividad': efectividad,
    };

    historial.add(jsonEncode(entrenamiento));

    await prefs.setStringList(
      'historial_entrenamientos',
      historial,
    );

    setState(() {
      encestados = 0;
      fallados = 0;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('¡Entrenamiento guardado correctamente!'),
      ),
    );
  }

  // Liberar los controladores
  @override
  void dispose() {
    encestadosController.dispose();
    falladosController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Entrenamiento'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'REGISTRO DE TIROS',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFFFF6B1A),
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),

            const SizedBox(height: 25),

            Row(
              children: [
                Expanded(
                  child: _tarjeta(
                    'ENCESTADOS',
                    encestados,
                    Colors.green,
                    Icons.check_circle,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _tarjeta(
                    'FALLADOS',
                    fallados,
                    Colors.redAccent,
                    Icons.cancel,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Card(
              color: const Color(0xFF1E1E1E),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text('EFECTIVIDAD'),
                    const SizedBox(height: 10),
                    Text(
                      '${efectividad.toStringAsFixed(1)}%',
                      style: const TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFFF6B1A),
                      ),
                    ),
                    Text('Total de tiros: $total'),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'REGISTRO EN VIVO',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            ElevatedButton.icon(
              onPressed: () => registrarTiro(true),
              icon: const Icon(Icons.check),
              label: const Text('ENCESTÉ'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(18),
              ),
            ),

            const SizedBox(height: 12),

            ElevatedButton.icon(
              onPressed: () => registrarTiro(false),
              icon: const Icon(Icons.close),
              label: const Text('FALLÉ'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(18),
              ),
            ),

            const SizedBox(height: 35),

            const Text(
              'REGISTRO MANUAL',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: encestadosController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Tiros encestados',
                prefixIcon: Icon(Icons.check_circle),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: falladosController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Tiros fallados',
                prefixIcon: Icon(Icons.cancel),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: guardarRegistroManual,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF6B1A),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(17),
              ),
              child: const Text('ACTUALIZAR RESULTADOS'),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: guardarEntrenamiento,
              icon: const Icon(Icons.save),
              label: const Text('GUARDAR ENTRENAMIENTO'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF6B1A),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(17),
              ),
            ),

            const SizedBox(height: 15),

            OutlinedButton(
              onPressed: () {
                setState(() {
                  encestados = 0;
                  fallados = 0;
                });
              },
              child: const Text('REINICIAR CONTADOR'),
            ),
          ],
        ),
      ),
    );
  }

  // Tarjetas de resultados
  Widget _tarjeta(
    String titulo,
    int cantidad,
    Color color,
    IconData icono,
  ) {
    return Card(
      color: const Color(0xFF1E1E1E),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Icon(icono, color: color, size: 30),
            const SizedBox(height: 10),
            Text(titulo),
            const SizedBox(height: 8),
            Text(
              '$cantidad',
              style: TextStyle(
                color: color,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
