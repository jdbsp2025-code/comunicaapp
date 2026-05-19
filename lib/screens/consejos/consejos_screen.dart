import 'package:flutter/material.dart';
import '../../models/consejo_comunal.dart';
import 'detalle_consejo_screen.dart';

class ConsejosScreen extends StatefulWidget {
  final List<ConsejoComunal> consejosMigrados;
  const ConsejosScreen({super.key, required this.consejosMigrados});

  @override
  State<ConsejosScreen> createState() => _ConsejosScreenState();
}

class _ConsejosScreenState extends State<ConsejosScreen> {
  final TextEditingController _busquedaController = TextEditingController();
  String _filtroEstatus = 'Todos';
  String _textoBusqueda = '';

  List<ConsejoComunal> get _consejosFiltrados {
    return widget.consejosMigrados.where((consejo) {
      final coincideEstatus =
          _filtroEstatus == 'Todos' || consejo.estatus == _filtroEstatus;
      final coincideBusqueda =
          _textoBusqueda.isEmpty ||
          consejo.nombre.toLowerCase().contains(_textoBusqueda.toLowerCase()) ||
          consejo.ubicacion.toLowerCase().contains(
            _textoBusqueda.toLowerCase(),
          );
      return coincideEstatus && coincideBusqueda;
    }).toList();
  }

  String _calcularTiempoRestante(String fechaVigencia) {
    try {
      final partes = fechaVigencia.split('-');
      if (partes.length != 3) return 'No disponible';
      final vigencia = DateTime(
        int.parse(partes[2]),
        int.parse(partes[1]),
        int.parse(partes[0]),
      );
      final ahora = DateTime.now();
      final diferencia = vigencia.difference(ahora);

      if (diferencia.isNegative) return 'VENCIDO';

      final dias = diferencia.inDays;
      final meses = (dias / 30).floor();
      final anios = (dias / 365).floor();

      if (anios > 0) return '$anios a, ${meses % 12} m';
      if (meses > 0) return '$meses m, ${dias % 30} d';
      return '$dias d';
    } catch (e) {
      return 'No disponible';
    }
  }

  @override
  void dispose() {
    _busquedaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtrados = _consejosFiltrados;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Consejos Comunales'),
        backgroundColor: Colors.green[700],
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
                  '${widget.consejosMigrados.length}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.filter_list),
            onSelected: (v) => setState(() => _filtroEstatus = v),
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'Todos', child: Text('Todos')),
              PopupMenuItem(value: 'Activo', child: Text('Vigentes')),
              PopupMenuItem(value: 'En formacion', child: Text('En formacion')),
              PopupMenuItem(value: 'Inactivo', child: Text('Inactivos')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _busquedaController,
              onChanged: (v) => setState(() => _textoBusqueda = v),
              decoration: InputDecoration(
                hintText: 'Buscar...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _textoBusqueda.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _busquedaController.clear();
                          setState(() => _textoBusqueda = '');
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
          ),
          Expanded(
            child: filtrados.isEmpty
                ? Center(
                    child: Text(
                      'No hay consejos comunales',
                      style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: filtrados.length,
                    itemBuilder: (context, index) {
                      final c = filtrados[index];
                      return _buildCard(c);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(ConsejoComunal consejo) {
    final tiempoRestante = _calcularTiempoRestante(consejo.fechaVigencia);
    final esAli = consejo.nombre == 'ALI PRIMERA';
    final esBrisa = consejo.nombre == 'BRISA DEL PEDREGAL';
    final colorBorde = esAli
        ? Colors.blue
        : (esBrisa ? Colors.teal : Colors.transparent);
    final vencido = tiempoRestante == 'VENCIDO';
    final estatusMostrar = vencido ? 'Vencido' : 'Vigente';
    final colorEstatus = vencido ? Colors.red : Colors.green;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: (esAli || esBrisa) ? 4 : 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: (esAli || esBrisa)
            ? BorderSide(color: colorBorde, width: 2)
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetalleConsejoScreen(consejo: consejo),
          ),
        ),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Fila principal
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: esAli
                        ? Colors.blue[100]
                        : (esBrisa ? Colors.teal[100] : Colors.green[100]),
                    radius: 25,
                    child: Icon(
                      (esAli || esBrisa) ? Icons.star : Icons.groups,
                      color: esAli
                          ? Colors.blue[700]
                          : (esBrisa ? Colors.teal[700] : Colors.green[700]),
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                consejo.nombre,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (esAli || esBrisa) ...[
                              const SizedBox(width: 6),
                              Icon(Icons.verified, color: colorBorde, size: 18),
                            ],
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Sector: ${consejo.sector}',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: colorEstatus.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: colorEstatus),
                    ),
                    child: Text(
                      estatusMostrar,
                      style: TextStyle(
                        color: colorEstatus,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // Fechas
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _infoRow(
                            Icons.how_to_vote,
                            'Eleccion:',
                            consejo.fechaEleccion,
                          ),
                          const SizedBox(height: 2),
                          _infoRow(
                            Icons.event,
                            'Vence:',
                            consejo.fechaVigencia,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: vencido ? Colors.red[50] : Colors.green[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: vencido
                              ? Colors.red[200]!
                              : Colors.green[200]!,
                        ),
                      ),
                      child: Column(
                        children: [
                          Text(
                            vencido ? 'VENCIDO' : 'Tiempo restante',
                            style: TextStyle(
                              fontSize: 9,
                              color: vencido ? Colors.red : Colors.green[700],
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            tiempoRestante,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: vencido ? Colors.red : Colors.green[700],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // Info adicional
              Row(
                children: [
                  _chip(Icons.location_city, consejo.municipio),
                  const SizedBox(width: 8),
                  _chip(Icons.place, consejo.parroquia),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  _chip(Icons.people, '${consejo.cantidadHabitantes} hab.'),
                  const SizedBox(width: 8),
                  _chip(Icons.how_to_vote, '${consejo.voceros.length} voceros'),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'Cod: ${consejo.codigoRegistro}',
                    style: TextStyle(color: Colors.grey[500], fontSize: 10),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: Colors.grey[600]),
        const SizedBox(width: 4),
        Text(label, style: TextStyle(fontSize: 10, color: Colors.grey[600])),
        const SizedBox(width: 2),
        Text(
          value,
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _chip(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: Colors.grey[600]),
        const SizedBox(width: 3),
        Text(text, style: TextStyle(fontSize: 11, color: Colors.grey[600])),
      ],
    );
  }
}
