// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import '../../database/datos_ejemplo.dart';
import '../home_screen.dart';

class MigracionScreen extends StatefulWidget {
  const MigracionScreen({super.key});

  @override
  State<MigracionScreen> createState() => _MigracionScreenState();
}

class _MigracionScreenState extends State<MigracionScreen> {
  final List<String> _disponibles = DatosEjemplo.nombresConsejos();
  bool _migrando = false;

  List<String> get _pendientes {
    return _disponibles
        .where(
          (nombre) => !ConsejosStore.consejos.any((c) => c.nombre == nombre),
        )
        .toList();
  }

  void _migrarConsejo(String nombre) {
    setState(() => _migrando = true);
    Future.delayed(const Duration(milliseconds: 300), () {
      if (!mounted) return;
      setState(() {
        final consejo = DatosEjemplo.todosLosConsejos().firstWhere(
          (c) => c.nombre == nombre,
          orElse: () => DatosEjemplo.crearAliPrimera(),
        );
        if (!ConsejosStore.consejos.any((c) => c.nombre == nombre)) {
          ConsejosStore.consejos.add(consejo);
        }
        _migrando = false;
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$nombre migrado exitosamente'),
          backgroundColor: Colors.green,
        ),
      );
    });
  }

  // ✅ NUEVO: Reversar consejo
  void _reversarConsejo(String nombre) {
    setState(() {
      ConsejosStore.consejos.removeWhere((c) => c.nombre == nombre);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$nombre eliminado de migracion'),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _migrarTodos() {
    setState(() => _migrando = true);
    Future.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;
      setState(() {
        final todos = DatosEjemplo.todosLosConsejos();
        for (final consejo in todos) {
          if (!ConsejosStore.consejos.any((c) => c.nombre == consejo.nombre)) {
            ConsejosStore.consejos.add(consejo);
          }
        }
        _migrando = false;
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Todos los consejos migrados'),
          backgroundColor: Colors.green,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final pendientes = _pendientes;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Migracion de Consejos'),
        backgroundColor: Colors.deepPurple[700],
        foregroundColor: Colors.white,
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${ConsejosStore.consejos.length}/${_disponibles.length}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.deepPurple[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.deepPurple[200]!),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, color: Colors.deepPurple),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      pendientes.isEmpty
                          ? 'Todos los consejos han sido migrados.'
                          : 'Migra los consejos o reversa los ya migrados.',
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            if (pendientes.isNotEmpty)
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: _migrando ? null : _migrarTodos,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: _migrando
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.upload_file),
                  label: Text(
                    _migrando
                        ? 'Migrando...'
                        : 'Migrar Todos (${pendientes.length})',
                    style: const TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            const SizedBox(height: 24),
            Text(
              'Consejos Disponibles (${_disponibles.length})',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: _disponibles.length,
                itemBuilder: (context, index) {
                  final nombre = _disponibles[index];
                  final yaMigrado = ConsejosStore.consejos.any(
                    (c) => c.nombre == nombre,
                  );
                  final consejo = yaMigrado
                      ? ConsejosStore.consejos.firstWhere(
                          (c) => c.nombre == nombre,
                        )
                      : null;

                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      leading: CircleAvatar(
                        backgroundColor: yaMigrado
                            ? Colors.green[100]
                            : Colors.grey[200],
                        radius: 20,
                        child: Icon(
                          yaMigrado ? Icons.check_circle : Icons.cloud_download,
                          color: yaMigrado ? Colors.green : Colors.grey[600],
                          size: 22,
                        ),
                      ),
                      title: Text(
                        nombre,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: yaMigrado ? Colors.black : Colors.grey[700],
                        ),
                      ),
                      subtitle: yaMigrado && consejo != null
                          ? Text(
                              '${consejo.voceros.length} voceros | ${consejo.cantidadHabitantes} hab.',
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey[600],
                              ),
                            )
                          : Text(
                              'Pendiente',
                              style: TextStyle(
                                color: Colors.orange[700],
                                fontSize: 11,
                              ),
                            ),
                      trailing: yaMigrado
                          ? Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Chip(
                                  label: Text(
                                    'Migrado',
                                    style: TextStyle(
                                      fontSize: 9,
                                      color: Colors.white,
                                    ),
                                  ),
                                  backgroundColor: Colors.green,
                                  visualDensity: VisualDensity.compact,
                                ),
                                const SizedBox(width: 4),
                                // ✅ BOTON REVERSAR
                                IconButton(
                                  icon: const Icon(
                                    Icons.undo,
                                    color: Colors.red,
                                    size: 18,
                                  ),
                                  onPressed: () => _reversarConsejo(nombre),
                                  tooltip: 'Reversar',
                                ),
                              ],
                            )
                          : ElevatedButton(
                              onPressed: _migrando
                                  ? null
                                  : () => _migrarConsejo(nombre),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.deepPurple,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                              ),
                              child: const Text(
                                'Migrar',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
