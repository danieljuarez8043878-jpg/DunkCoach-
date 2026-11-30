
import 'package:flutter/material.dart';
import 'training_screen.dart';
import 'history_screen.dart';
import 'stats_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const naranja = Color(0xFFFF6B1A);
  static const fondo = Color(0xFF121212);
  static const tarjeta = Color(0xFF1E1E1E);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondo,
      appBar: AppBar(
        backgroundColor: fondo,
        elevation: 0,
        title: const Text(
          'DUNKCOACH',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProfileScreen(),
                ),
              );
            },
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          const Text(
            'BIENVENIDO DE NUEVO',
            style: TextStyle(
              color: naranja,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Es hora de mejorar.',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 25),

          // Tarjeta principal
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: tarjeta,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: naranja.withOpacity(0.5),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Icon(
                  Icons.sports_basketball,
                  color: naranja,
                  size: 55,
                ),

                const SizedBox(height: 15),

                const Text(
                  'TU PRÓXIMO ENTRENAMIENTO',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    letterSpacing: 1,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Cada tiro cuenta.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('COMENZAR ENTRENAMIENTO'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: naranja,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.all(16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const TrainingScreen(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          const Text(
            'TU PROGRESO',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),

          const SizedBox(height: 15),

          // Tarjetas de opciones
          Row(
            children: [
              Expanded(
                child: crearOpcion(
                  context,
                  Icons.history,
                  'Historial',
                  'Tus sesiones',
                  const HistoryScreen(),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: crearOpcion(
                  context,
                  Icons.bar_chart,
                  'Estadísticas',
                  'Tu rendimiento',
                  const StatsScreen(),
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          // Perfil
          Container(
            decoration: BoxDecoration(
              color: tarjeta,
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: naranja,
                child: Icon(
                  Icons.person,
                  color: Colors.white,
                ),
              ),
              title: const Text(
                'Mi perfil',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: const Text(
                'Consulta tu cuenta',
                style: TextStyle(color: Colors.white60),
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                color: naranja,
                size: 18,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProfileScreen(),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 30),

          const Center(
            child: Text(
              'DUNKCOACH  •  TRAIN HARDER',
              style: TextStyle(
                color: Colors.white38,
                fontSize: 11,
                letterSpacing: 2,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget crearOpcion(
    BuildContext context,
    IconData icono,
    String titulo,
    String descripcion,
    Widget pantalla,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => pantalla,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: tarjeta,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icono,
              color: naranja,
              size: 35,
            ),

            const SizedBox(height: 15),

            Text(
              titulo,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              descripcion,
              style: const TextStyle(
                color: Colors.white60,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
