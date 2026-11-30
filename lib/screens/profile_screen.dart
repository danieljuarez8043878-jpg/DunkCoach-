
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String nombre = 'Cargando...';
  String correo = 'Cargando...';

  @override
  void initState() {
    super.initState();
    cargarPerfil();
  }

  Future<void> cargarPerfil() async {
    final usuario = await AuthService.obtenerSesion();

    if (!mounted) return;

    setState(() {
      nombre = usuario?['nombre'] ?? 'Usuario';
      correo = usuario?['correo'] ?? 'Sin correo';
    });
  }

  Future<void> salir() async {
    await AuthService.cerrarSesion();

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginScreen(),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi perfil'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 30),

            const CircleAvatar(
              radius: 55,
              backgroundColor: Color(0xFFFF6B1A),
              child: Icon(
                Icons.person,
                size: 65,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              nombre,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 10),

            const Text(
              'Mi cuenta DunkCoach',
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 40),

            ListTile(
              leading: const Icon(
                Icons.person,
                color: Color(0xFFFF6B1A),
              ),
              title: const Text('Nombre completo'),
              subtitle: Text(nombre),
            ),

            const Divider(),

            ListTile(
              leading: const Icon(
                Icons.email,
                color: Color(0xFFFF6B1A),
              ),
              title: const Text('Correo electrónico'),
              subtitle: Text(correo),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.logout),
                label: const Text('CERRAR SESIÓN'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(15),
                ),
                onPressed: salir,
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
