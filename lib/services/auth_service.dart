
import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String claveUsuarios = 'usuarios_dunkcoach';
  static const String claveSesion = 'sesion_dunkcoach';

  static String encriptarPassword(String password) {
    return sha256.convert(utf8.encode(password)).toString();
  }

  static Future<String?> registrarUsuario(
    String nombre,
    String correo,
    String password,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> usuarios =
        prefs.getStringList(claveUsuarios) ?? [];

    for (String usuario in usuarios) {
      final datos = jsonDecode(usuario);

      if (datos['correo'] == correo) {
        return 'Este correo ya está registrado';
      }
    }

    Map<String, dynamic> nuevoUsuario = {
      'nombre': nombre,
      'correo': correo,
      'password': encriptarPassword(password),
    };

    usuarios.add(jsonEncode(nuevoUsuario));

    await prefs.setStringList(claveUsuarios, usuarios);

    return null;
  }

  static Future<Map<String, dynamic>?> iniciarSesion(
    String correo,
    String password,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> usuarios =
        prefs.getStringList(claveUsuarios) ?? [];

    String passwordHash = encriptarPassword(password);

    for (String usuario in usuarios) {
      final datos = jsonDecode(usuario);

      if (datos['correo'] == correo &&
          datos['password'] == passwordHash) {

        Map<String, dynamic> sesion = {
          'nombre': datos['nombre'],
          'correo': datos['correo'],
        };

        await prefs.setString(
          claveSesion,
          jsonEncode(sesion),
        );

        return sesion;
      }
    }

    return null;
  }

  static Future<Map<String, dynamic>?> obtenerSesion() async {
    final prefs = await SharedPreferences.getInstance();

    String? sesion = prefs.getString(claveSesion);

    if (sesion == null) return null;

    return jsonDecode(sesion);
  }

  static Future<void> cerrarSesion() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(claveSesion);
  }
}
