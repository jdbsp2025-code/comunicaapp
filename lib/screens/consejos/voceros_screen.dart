import 'package:flutter/material.dart';
import '../../models/consejo_comunal.dart';
import '../../models/vocero.dart';

class VocerosScreen extends StatefulWidget {
  final ConsejoComunal consejo;
  const VocerosScreen({super.key, required this.consejo});

  @override
  State<VocerosScreen> createState() => _VocerosScreenState();
}

class _VocerosScreenState extends State<VocerosScreen> {
  String _filtroUnidad = 'Todas';
  String _filtroTipo = 'Todos';
  final TextEditingController _busquedaController = TextEditingController();
  String _textoBusqueda = '';

  List<Vocero> get _todosVoceros {
    return widget.consejo.voceros.whereType<Vocero>().toList();
  }

  List<Vocero> get _vocerosFiltrados {
    return _todosVoceros.where((v) {
      final coincideUnidad =
          _filtroUnidad == 'Todas' || v.unidad == _filtroUnidad;
      final coincideTipo = _filtroTipo == 'Todos' || v.tipo == _filtroTipo;
      final coincideBusqueda =
          _textoBusqueda.isEmpty ||
          v.nombreCompleto.toLowerCase().contains(
            _textoBusqueda.toLowerCase(),
          ) ||
          v.cedula.toLowerCase().contains(_textoBusqueda.toLowerCase()) ||
          v.comite.toLowerCase().contains(_textoBusqueda.toLowerCase());
      return coincideUnidad && coincideTipo && coincideBusqueda;
    }).toList();
  }

  List<Vocero> _ordenarEjecutiva(List<Vocero> voceros) {
    if (_filtroUnidad != 'Todas' && _filtroUnidad != 'Ejecutiva') {
      return voceros;
    }
    if (_filtroTipo != 'Todos') return voceros;
    if (_textoBusqueda.isNotEmpty) return voceros;

    final ejecutivos = voceros.where((v) => v.unidad == 'Ejecutiva').toList();
    final otros = voceros.where((v) => v.unidad != 'Ejecutiva').toList();

    final Map<String, List<Vocero>> porComite = {};
    for (final v in ejecutivos) {
      porComite.putIfAbsent(v.comite, () => []);
      porComite[v.comite]!.add(v);
    }

    final List<Vocero> ordenados = [];
    for (final entry in porComite.entries) {
      final principal = entry.value.firstWhere(
        (v) => v.tipo == 'Principal',
        orElse: () => entry.value.first,
      );
      final suplente = entry.value.firstWhere(
        (v) => v.tipo == 'Suplente',
        orElse: () => principal,
      );

      ordenados.add(principal);
      if (suplente != principal) {
        ordenados.add(suplente);
      }
    }

    return [...ordenados, ...otros];
  }

  @override
  void dispose() {
    _busquedaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtrados = _ordenarEjecutiva(_vocerosFiltrados);

    return Scaffold(
      appBar: AppBar(
        title: Text('Voceros - ${widget.consejo.nombre}'),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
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
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                _buildFiltroUnidad(),
                const SizedBox(width: 12),
                _buildFiltroTipo(),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Text(
                  '${filtrados.length} vocero(s)',
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
                const Spacer(),
                Text(
                  'Total: ${_todosVoceros.length}',
                  style: TextStyle(color: Colors.grey[500], fontSize: 12),
                ),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: filtrados.isEmpty
                ? Center(
                    child: Text(
                      'No se encontraron voceros',
                      style: TextStyle(color: Colors.grey[600], fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: filtrados.length,
                    itemBuilder: (context, index) {
                      final v = filtrados[index];
                      return _buildCard(v);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFiltroUnidad() {
    final unidades = <String, int>{'Todas': _todosVoceros.length};
    for (final v in _todosVoceros) {
      unidades[v.unidad] = (unidades[v.unidad] ?? 0) + 1;
    }
    return Row(
      children: [
        Text(
          'Unidad:',
          style: TextStyle(fontSize: 11, color: Colors.grey[600]),
        ),
        const SizedBox(width: 4),
        ...unidades.entries.map(
          (e) => Padding(
            padding: const EdgeInsets.only(right: 4),
            child: FilterChip(
              label: Text(
                '${e.key} (${e.value})',
                style: const TextStyle(fontSize: 10),
              ),
              selected: _filtroUnidad == e.key,
              onSelected: (_) => setState(() => _filtroUnidad = e.key),
              visualDensity: VisualDensity.compact,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFiltroTipo() {
    final tipos = <String, int>{
      'Todos': _todosVoceros.length,
      'Principal': 0,
      'Suplente': 0,
    };
    for (final v in _todosVoceros) {
      if (v.tipo == 'Principal') {
        tipos['Principal'] = (tipos['Principal'] ?? 0) + 1;
      }
      if (v.tipo == 'Suplente') {
        tipos['Suplente'] = (tipos['Suplente'] ?? 0) + 1;
      }
    }
    return Row(
      children: [
        Text('Tipo:', style: TextStyle(fontSize: 11, color: Colors.grey[600])),
        const SizedBox(width: 4),
        ...tipos.entries.map(
          (e) => Padding(
            padding: const EdgeInsets.only(right: 4),
            child: FilterChip(
              label: Text(
                '${e.key} (${e.value})',
                style: const TextStyle(fontSize: 10),
              ),
              selected: _filtroTipo == e.key,
              onSelected: (_) => setState(() => _filtroTipo = e.key),
              visualDensity: VisualDensity.compact,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCard(Vocero v) {
    Color tipoColor = v.tipo == 'Principal' ? Colors.blue : Colors.orange;
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ExpansionTile(
        leading: CircleAvatar(
          backgroundColor: tipoColor.withOpacity(0.1),
          child: Icon(
            v.tipo == 'Principal' ? Icons.person : Icons.person_outline,
            color: tipoColor,
            size: 24,
          ),
        ),
        title: Text(
          v.nombreCompleto,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        subtitle: Text(
          v.comite,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: tipoColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            v.tipo,
            style: TextStyle(
              fontSize: 10,
              color: tipoColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              children: [
                _dato('Unidad', v.unidad),
                _dato('Tipo', v.tipo),
                _dato('Cedula', v.cedula),
                _dato(
                  'Telefono',
                  v.telefono.isEmpty ? 'No registrado' : v.telefono,
                ),
                _dato('Votos', v.votos.toString()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _dato(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}
