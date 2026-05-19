import 'package:flutter/material.dart';
import '../../models/consejo_comunal.dart';
import 'voceros_screen.dart';
import 'adendum_screen.dart';

class DetalleConsejoScreen extends StatelessWidget {
  final ConsejoComunal consejo;

  const DetalleConsejoScreen({super.key, required this.consejo});

  Color _colorEstatus(String estatus) {
    switch (estatus) {
      case 'Activo':
        return Colors.green;
      case 'En formacion':
        return Colors.orange;
      case 'Inactivo':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(consejo.nombre),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
        actions: [
          // Botón ADENDUM
          IconButton(
            icon: const Icon(Icons.note_add),
            tooltip: 'Adendum',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      AdendumScreen(nombreConsejo: consejo.nombre),
                ),
              );
            },
          ),
          // Botón Voceros
          IconButton(
            icon: const Icon(Icons.people),
            tooltip: 'Ver Voceros',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => VocerosScreen(consejo: consejo),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Encabezado
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.green[100],
                      radius: 40,
                      child: Icon(
                        Icons.groups,
                        color: Colors.green[700],
                        size: 45,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      consejo.nombre,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: _colorEstatus(consejo.estatus).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: _colorEstatus(consejo.estatus),
                        ),
                      ),
                      child: Text(
                        consejo.estatus,
                        style: TextStyle(
                          color: _colorEstatus(consejo.estatus),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Codigo: ${consejo.codigoRegistro}',
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            _sectionTitle('Informacion General'),
            _infoRow(Icons.map, 'Estado', consejo.estado),
            _infoRow(Icons.location_city, 'Municipio', consejo.municipio),
            _infoRow(Icons.place, 'Parroquia', consejo.parroquia),
            _infoRow(Icons.location_on, 'Sector', consejo.sector),
            _infoRow(
              Icons.calendar_today,
              'Fecha de creacion',
              consejo.fechaCreacion,
            ),
            _infoRow(
              Icons.how_to_vote,
              'Fecha de eleccion',
              consejo.fechaEleccion,
            ),
            _infoRow(Icons.event, 'Vigencia hasta', consejo.fechaVigencia),
            _infoRow(
              Icons.people,
              'Habitantes',
              '${consejo.cantidadHabitantes}',
            ),
            _infoRow(
              Icons.meeting_room,
              'Lugar de reunion',
              consejo.lugarReunion,
            ),
            _infoRow(
              Icons.gps_fixed,
              'Coordenadas',
              '${consejo.latitud}, ${consejo.longitud}',
            ),

            const SizedBox(height: 20),
            _sectionTitle('Autorizados para Banca'),
            if (consejo.autorizadosBanca.isEmpty)
              Text(
                'No hay autorizados',
                style: TextStyle(color: Colors.grey[500]),
              )
            else
              ...consejo.autorizadosBanca.map(
                (a) => Card(
                  margin: const EdgeInsets.only(bottom: 4),
                  child: ListTile(
                    leading: const Icon(
                      Icons.account_balance,
                      color: Colors.blue,
                    ),
                    title: Text(a, style: const TextStyle(fontSize: 14)),
                  ),
                ),
              ),

            const SizedBox(height: 20),
            _sectionTitle('Voceros'),
            Card(
              child: ListTile(
                leading: const Icon(Icons.people, color: Colors.green),
                title: Text(
                  '${consejo.voceros.length} vocero(s) registrado(s)',
                ),
                subtitle: const Text('Organizados por unidades'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => VocerosScreen(consejo: consejo),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.green,
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey[600]),
          const SizedBox(width: 8),
          Text(
            '$label: ',
            style: TextStyle(color: Colors.grey[600], fontSize: 13),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}
