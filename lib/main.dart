// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'screens/home_screen.dart';

void main() {
  runApp(const ComunicaApp());
}

class ComunicaApp extends StatelessWidget {
  const ComunicaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ComunicaApp',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const LoginScreen(),
    );
  }
}

// ==========================================
// BASE DE DATOS LOCAL (SharedPreferences)
// ==========================================
class UserDatabase {
  static const String _key = 'usuarios';

  static Future<SharedPreferences> get _prefs =>
      SharedPreferences.getInstance();

  static Future<List<Map<String, dynamic>>> _getUsers() async {
    final prefs = await _prefs;
    final data = prefs.getString(_key);
    if (data == null) {
      // Crear admin por defecto
      final admin = [
        {
          'nombre': 'MANUEL',
          'apellido': 'PARRA',
          'usuario': 'admin',
          'clave': '1234',
          'rol': 'admin',
          'permisos': ['consejos', 'migracion', 'seguridad'],
        },
      ];
      await prefs.setString(_key, jsonEncode(admin));
      return admin;
    }
    return List<Map<String, dynamic>>.from(jsonDecode(data));
  }

  static Future<void> _saveUsers(List<Map<String, dynamic>> users) async {
    final prefs = await _prefs;
    await prefs.setString(_key, jsonEncode(users));
  }

  static Future<bool> addUser(
    String nombre,
    String apellido,
    String usuario,
    String clave,
  ) async {
    final users = await _getUsers();
    if (users.any((u) => u['usuario'] == usuario)) return false;

    users.add({
      'nombre': nombre,
      'apellido': apellido,
      'usuario': usuario,
      'clave': clave,
      'rol': 'admin', // ✅ Todos admin
      'permisos': ['consejos', 'migracion', 'seguridad'],
    });
    await _saveUsers(users);
    return true;
  }

  static Future<Map<String, dynamic>?> login(
    String usuario,
    String clave,
  ) async {
    final users = await _getUsers();
    try {
      return users.firstWhere(
        (u) => u['usuario'] == usuario && u['clave'] == clave,
      );
    } catch (e) {
      return null;
    }
  }

  static Future<List<Map<String, dynamic>>> getUsers() async {
    return await _getUsers();
  }

  static Future<bool> updateUser(
    String usuarioActual,
    String nuevoUsuario,
    String nuevaClave,
    String rol,
    List<String> permisos,
  ) async {
    final users = await _getUsers();
    for (int i = 0; i < users.length; i++) {
      if (users[i]['usuario'] == usuarioActual) {
        users[i]['usuario'] = nuevoUsuario;
        users[i]['clave'] = nuevaClave;
        users[i]['rol'] = rol;
        users[i]['permisos'] = permisos;
        await _saveUsers(users);
        return true;
      }
    }
    return false;
  }

  static Future<bool> deleteUser(String usuario) async {
    if (usuario == 'admin') return false;
    final users = await _getUsers();
    users.removeWhere((u) => u['usuario'] == usuario);
    await _saveUsers(users);
    return true;
  }
}

// ==========================================
// PANTALLA DE LOGIN
// ==========================================
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _usuarioController = TextEditingController();
  final _claveController = TextEditingController();
  bool _obscureClave = true;

  @override
  void dispose() {
    _usuarioController.dispose();
    _claveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.chat_bubble_rounded,
                  size: 100,
                  color: Colors.blue,
                ),
                const SizedBox(height: 20),
                const Text(
                  'ComunicaApp',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Inicia sesion para continuar',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
                const SizedBox(height: 40),
                TextField(
                  controller: _usuarioController,
                  decoration: InputDecoration(
                    labelText: 'Usuario',
                    hintText: 'Ingresa tu usuario',
                    prefixIcon: const Icon(Icons.person),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _claveController,
                  obscureText: _obscureClave,
                  decoration: InputDecoration(
                    labelText: 'Clave',
                    hintText: 'Ingresa tu clave',
                    prefixIcon: const Icon(Icons.lock),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureClave ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: () =>
                          setState(() => _obscureClave = !_obscureClave),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _iniciarSesion,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Iniciar Sesion',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const RegisterScreen(),
                      ),
                    );
                    _usuarioController.clear();
                    _claveController.clear();
                  },
                  child: const Text(
                    'No tienes cuenta? Registrate',
                    style: TextStyle(color: Colors.blue, fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _iniciarSesion() async {
    String usuario = _usuarioController.text.trim();
    String clave = _claveController.text.trim();

    if (usuario.isEmpty || clave.isEmpty) {
      _mostrarMensaje('Por favor completa todos los campos', Colors.orange);
      return;
    }

    final user = await UserDatabase.login(usuario, clave);
    if (user != null) {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => HomeScreen(
            nombreCompleto: '${user['nombre']} ${user['apellido']}',
            usuario: user,
          ),
        ),
      );
    } else {
      _mostrarMensaje('Usuario o clave incorrectos', Colors.red);
    }
  }

  void _mostrarMensaje(String mensaje, Color color) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        backgroundColor: color,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}

// ==========================================
// PANTALLA DE REGISTRO
// ==========================================
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nombreController = TextEditingController();
  final _apellidoController = TextEditingController();
  final _usuarioController = TextEditingController();
  final _claveController = TextEditingController();
  final _confirmarClaveController = TextEditingController();
  bool _obscureClave = true;
  bool _obscureConfirmarClave = true;

  @override
  void dispose() {
    _nombreController.dispose();
    _apellidoController.dispose();
    _usuarioController.dispose();
    _claveController.dispose();
    _confirmarClaveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Crear Cuenta'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Text(
                'Registrate en ComunicaApp',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 30),
              _tfield(
                _nombreController,
                'Nombre',
                'Ingresa tu nombre',
                Icons.person_outline,
              ),
              const SizedBox(height: 16),
              _tfield(
                _apellidoController,
                'Apellido',
                'Ingresa tu apellido',
                Icons.person_outline,
              ),
              const SizedBox(height: 16),
              _tfield(
                _usuarioController,
                'Usuario',
                'Elige un nombre de usuario',
                Icons.alternate_email,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _claveController,
                obscureText: _obscureClave,
                decoration: InputDecoration(
                  labelText: 'Clave',
                  hintText: 'Crea una clave',
                  prefixIcon: const Icon(Icons.lock),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureClave ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () =>
                        setState(() => _obscureClave = !_obscureClave),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _confirmarClaveController,
                obscureText: _obscureConfirmarClave,
                decoration: InputDecoration(
                  labelText: 'Confirmar Clave',
                  hintText: 'Repite tu clave',
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureConfirmarClave
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                    onPressed: () => setState(
                      () => _obscureConfirmarClave = !_obscureConfirmarClave,
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _registrarse,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Registrarse',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'Ya tienes cuenta? Inicia Sesion',
                    style: TextStyle(color: Colors.blue, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tfield(
    TextEditingController ctrl,
    String label,
    String hint,
    IconData icon,
  ) {
    return TextField(
      controller: ctrl,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _registrarse() async {
    String nombre = _nombreController.text.trim();
    String apellido = _apellidoController.text.trim();
    String usuario = _usuarioController.text.trim();
    String clave = _claveController.text.trim();
    String confirmarClave = _confirmarClaveController.text.trim();

    if (nombre.isEmpty ||
        apellido.isEmpty ||
        usuario.isEmpty ||
        clave.isEmpty) {
      _mostrarMensaje('Por favor completa todos los campos', Colors.orange);
      return;
    }
    if (clave != confirmarClave) {
      _mostrarMensaje('Las claves no coinciden', Colors.red);
      return;
    }
    if (clave.length < 4) {
      _mostrarMensaje(
        'La clave debe tener al menos 4 caracteres',
        Colors.orange,
      );
      return;
    }

    final success = await UserDatabase.addUser(
      nombre,
      apellido,
      usuario,
      clave,
    );
    if (success) {
      _mostrarMensaje(
        'Registro exitoso! Ahora inicia sesion como ADMIN',
        Colors.green,
      );
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) Navigator.pop(context);
      });
    } else {
      _mostrarMensaje(
        'El usuario ya existe. Elige otro nombre de usuario',
        Colors.red,
      );
    }
  }

  void _mostrarMensaje(String mensaje, Color color) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        backgroundColor: color,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
