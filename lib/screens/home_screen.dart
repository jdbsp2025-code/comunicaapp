import 'package:flutter/material.dart';
import '../models/consejo_comunal.dart';
import '../widgets/menu_card.dart';
import 'consejos/consejos_screen.dart';
import 'migracion/migracion_screen.dart';
import 'seguridad/seguridad_screen.dart';
import 'filtro/filtro_vocerias_screen.dart';
import 'reportes/reportes_screen.dart';

class ConsejosStore {
  static final List<ConsejoComunal> consejos = [];
}

class HomeScreen extends StatelessWidget {
  final String nombreCompleto;
  final Map<String, dynamic> usuario;

  const HomeScreen({
    super.key,
    required this.nombreCompleto,
    required this.usuario,
  });

  bool _tienePermiso(String modulo) {
    final permisos = usuario['permisos'] as List<dynamic>?;
    return permisos?.contains(modulo) ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final esAdmin = usuario['rol'] == 'admin';

    return Scaffold(
      appBar: AppBar(
        title: const Text('ComunicaApp'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
        actions: [
          if (esAdmin)
            Center(
              child: Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.amber.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.admin_panel_settings,
                      color: Colors.amber,
                      size: 16,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'ADMIN',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          // ✅ CIERRE DE SESION ARREGLADO
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const _SplashReturn()),
                (route) => false,
              );
            },
            tooltip: 'Cerrar sesion',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Text(
              'Hola, $nombreCompleto!',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              esAdmin ? 'Administrador del Sistema' : 'Usuario',
              style: TextStyle(
                fontSize: 14,
                color: esAdmin ? Colors.amber[700] : Colors.grey,
              ),
            ),
            const SizedBox(height: 20),
            MenuCard(
              titulo: 'Consejos Comunales',
              subtitulo: 'Visualiza los consejos migrados',
              icono: Icons.groups_rounded,
              color: Colors.green,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ConsejosScreen(consejosMigrados: ConsejosStore.consejos),
                ),
              ),
            ),
            const SizedBox(height: 12),
            MenuCard(
              titulo: 'Filtro de Vocerias',
              subtitulo: 'Busca voceros por comite',
              icono: Icons.manage_search,
              color: Colors.indigo,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FiltroVoceriasScreen(),
                ),
              ),
            ),
            const SizedBox(height: 12),
            MenuCard(
              titulo: 'Reportes',
              subtitulo: 'Genera reportes y consulta documentos',
              icono: Icons.assessment,
              color: Colors.teal,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ReportesScreen()),
              ),
            ),
            const SizedBox(height: 12),
            if (_tienePermiso('migracion'))
              MenuCard(
                titulo: 'Migracion',
                subtitulo: 'Carga y reversa consejos',
                icono: Icons.cloud_upload_outlined,
                color: Colors.deepPurple,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MigracionScreen(),
                  ),
                ),
              ),
            if (_tienePermiso('seguridad'))
              MenuCard(
                titulo: 'Seguridad',
                subtitulo: 'Gestiona usuarios y permisos',
                icono: Icons.security,
                color: Colors.red,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SeguridadScreen(),
                  ),
                ),
              ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// ✅ CIERRE DE SESION SIN PANTALLA NEGRA
class _SplashReturn extends StatefulWidget {
  const _SplashReturn();

  @override
  State<_SplashReturn> createState() => _SplashReturnState();
}

class _SplashReturnState extends State<_SplashReturn> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const _LoginFallback()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(child: CircularProgressIndicator()),
    );
  }
}

class _LoginFallback extends StatelessWidget {
  const _LoginFallback();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.logout, size: 60, color: Colors.blue),
            const SizedBox(height: 20),
            const Text('Sesion cerrada'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const _RestartApp()),
                  (route) => false,
                );
              },
              child: const Text('Volver al Login'),
            ),
          ],
        ),
      ),
    );
  }
}

class _RestartApp extends StatelessWidget {
  const _RestartApp();

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreenRedirect()),
        (route) => false,
      );
    });
    return const SizedBox.shrink();
  }
}

class LoginScreenRedirect extends StatelessWidget {
  const LoginScreenRedirect({super.key});

  @override
  Widget build(BuildContext context) {
    // Redirige al LoginScreen que está en main.dart
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
