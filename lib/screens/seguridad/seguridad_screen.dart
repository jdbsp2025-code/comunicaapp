import 'package:flutter/material.dart';
import '../../main.dart';

class SeguridadScreen extends StatefulWidget {
  const SeguridadScreen({super.key});

  @override
  State<SeguridadScreen> createState() => _SeguridadScreenState();
}

class _SeguridadScreenState extends State<SeguridadScreen> {
  List<Map<String, dynamic>> _usuarios = [];

  @override
  void initState() {
    super.initState();
    _cargarUsuarios();
  }

  void _cargarUsuarios() {
    setState(() async {
      _usuarios = await UserDatabase.getUsers();
    });
  }

  void _editarUsuario(Map<String, dynamic> usuario) {
    final usuarioCtrl = TextEditingController(text: usuario['usuario']);
    final claveCtrl = TextEditingController(text: usuario['clave']);
    String rol = usuario['rol'];
    List<String> permisos = List<String>.from(usuario['permisos']);

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text('Editar: ${usuario['nombre']} ${usuario['apellido']}'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: usuarioCtrl,
                  decoration: InputDecoration(
                    labelText: 'Usuario',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: claveCtrl,
                  decoration: InputDecoration(
                    labelText: 'Clave',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: rol,
                  decoration: InputDecoration(
                    labelText: 'Rol',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'admin',
                      child: Text('Administrador'),
                    ),
                    DropdownMenuItem(value: 'usuario', child: Text('Usuario')),
                  ],
                  onChanged: (v) {
                    setDialogState(() {
                      rol = v!;
                      if (rol == 'admin') {
                        permisos = ['consejos', 'migracion', 'seguridad'];
                      }
                    });
                  },
                ),
                const SizedBox(height: 16),
                const Text(
                  'Permisos:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                if (usuario['usuario'] != 'admin')
                  ...['consejos', 'migracion', 'seguridad'].map((permiso) {
                    return CheckboxListTile(
                      title: Text(permiso),
                      value: permisos.contains(permiso),
                      onChanged: (v) {
                        setDialogState(() {
                          if (v == true) {
                            permisos.add(permiso);
                          } else {
                            permisos.remove(permiso);
                          }
                        });
                      },
                      dense: true,
                    );
                  })
                else
                  const Text(
                    'El admin tiene todos los permisos por defecto',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                UserDatabase.updateUser(
                  usuario['usuario'],
                  usuarioCtrl.text.trim(),
                  claveCtrl.text.trim(),
                  rol,
                  permisos,
                );
                Navigator.pop(context);
                _cargarUsuarios();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Usuario actualizado'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }

  void _eliminarUsuario(Map<String, dynamic> usuario) {
    if (usuario['usuario'] == 'admin') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se puede eliminar al administrador'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar Usuario'),
        content: Text(
          'Eliminar a ${usuario['nombre']} ${usuario['apellido']}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              UserDatabase.deleteUser(usuario['usuario']);
              Navigator.pop(context);
              _cargarUsuarios();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Usuario eliminado'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Seguridad - Gestion de Usuarios'),
        backgroundColor: Colors.red[700],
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
                  '${_usuarios.length} usuarios',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _usuarios.length,
        itemBuilder: (context, index) {
          final user = _usuarios[index];
          final esAdmin = user['usuario'] == 'admin';

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                backgroundColor: esAdmin ? Colors.amber[100] : Colors.blue[100],
                child: Icon(
                  esAdmin ? Icons.admin_panel_settings : Icons.person,
                  color: esAdmin ? Colors.amber[700] : Colors.blue[700],
                ),
              ),
              title: Row(
                children: [
                  Text(
                    '${user['nombre']} ${user['apellido']}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  if (esAdmin) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.amber,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'ADMIN',
                        style: TextStyle(fontSize: 10, color: Colors.white),
                      ),
                    ),
                  ],
                ],
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text('Usuario: ${user['usuario']}'),
                  Text(
                    'Permisos: ${(user['permisos'] as List).join(", ")}',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    onPressed: () => _editarUsuario(user),
                    tooltip: 'Editar',
                  ),
                  if (!esAdmin)
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _eliminarUsuario(user),
                      tooltip: 'Eliminar',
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
