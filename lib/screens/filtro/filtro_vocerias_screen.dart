import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../../models/vocero.dart';
import '../home_screen.dart';
import '../../database/adendum_ali_primera.dart';
import '../../database/adendum_el_motor.dart';
import '../../database/adendum_caja_agua.dart';
import '../../database/adendum_pueblo_abajo.dart';
import '../../database/adendum_cuatro_cobres.dart';
import '../../database/adendum_brisa_pedregal.dart';
import '../../database/adendum_ezequiel_zamora.dart';
import '../../database/adendum_los_jabillos_2.dart';
import '../../database/adendum_antonio_jose_sucre.dart';

class FiltroVoceriasScreen extends StatefulWidget {
  const FiltroVoceriasScreen({super.key});

  @override
  State<FiltroVoceriasScreen> createState() => _FiltroVoceriasScreenState();
}

class _FiltroVoceriasScreenState extends State<FiltroVoceriasScreen> {
  String? _tipoUnidad;
  String? _voceriaSeleccionada;
  String? _consejoSeleccionado;
  String _tipoVocero = 'Todos';
  bool _seleccionarTodasVocerias = false;

  List<Map<String, dynamic>> _resultados = [];
  bool _busquedaRealizada = false;
  bool _generandoPdf = false;

  List<Map<String, dynamic>> _todosVoceros = [];
  List<String> _consejosDisponibles = [];

  @override
  void initState() {
    super.initState();
    _cargarDatos();
  }

  void _cargarDatos() {
    _todosVoceros = _obtenerTodosVoceros();
    final consejos = <String>{};
    for (final v in _todosVoceros) {
      consejos.add(v['consejo'] as String);
    }
    _consejosDisponibles = consejos.toList();
    _consejosDisponibles.sort();
  }

  List<Map<String, dynamic>> _obtenerTodosVoceros() {
    final todos = <Map<String, dynamic>>[];

    for (final consejo in ConsejosStore.consejos) {
      for (final vocero in consejo.voceros) {
        if (vocero is Vocero) {
          todos.add({
            'nombre': vocero.nombreCompleto,
            'cedula': vocero.cedula,
            'telefono': vocero.telefono.isEmpty
                ? 'No registrado'
                : vocero.telefono,
            'voceria': vocero.comite,
            'consejo': consejo.nombre,
            'tipo': vocero.tipo,
            'unidad': vocero.unidad,
            'votos': vocero.votos,
          });
        }
      }
    }

    final adendums = {
      'ALI PRIMERA': AdendumAliPrimera.voceros(),
      'EL MOTOR': AdendumElMotor.voceros(),
      'CAJA DE AGUA': AdendumCajaAgua.voceros(),
      'PUEBLO ABAJO': AdendumPuebloAbajo.voceros(),
      'CUATRO COBRES': AdendumCuatroCobres.voceros(),
      'BRISA DEL PEDREGAL': AdendumBrisaPedregal.voceros(),
      'EZEQUIEL ZAMORA': AdendumEzequielZamora.voceros(),
      'LOS JABILLOS 2': AdendumLosJabillos2.voceros(),
      'ANTONIO JOSE DE SUCRE': AdendumAntonioJoseSucre.voceros(),
    };

    adendums.forEach((consejo, voceros) {
      for (final v in voceros) {
        todos.add({
          'nombre': v.nombreCompleto,
          'cedula': v.cedula,
          'telefono': v.telefono.isEmpty ? 'No registrado' : v.telefono,
          'voceria': v.comite,
          'consejo': '$consejo (Adendum)',
          'tipo': v.tipo,
          'unidad': 'Adendum',
          'votos': v.votos,
        });
      }
    });

    return todos;
  }

  List<String> _obtenerVoceriasPorUnidad(String? unidad) {
    if (unidad == null) return [];
    final vocerias = <String>{};
    for (final v in _todosVoceros) {
      if (v['unidad'] == unidad ||
          (unidad == 'Adendum' && v['unidad'] == 'Adendum')) {
        vocerias.add(v['voceria'] as String);
      }
    }
    final lista = vocerias.toList();
    lista.sort();
    return lista;
  }

  void _buscar() {
    List<Map<String, dynamic>> resultados = List.from(_todosVoceros);

    if (_tipoUnidad != null) {
      resultados = resultados.where((v) => v['unidad'] == _tipoUnidad).toList();
    }

    if (!_seleccionarTodasVocerias && _voceriaSeleccionada != null) {
      resultados = resultados
          .where((v) => v['voceria'] == _voceriaSeleccionada)
          .toList();
    }

    if (_consejoSeleccionado != null && _consejoSeleccionado != 'Todos') {
      resultados = resultados
          .where((v) => v['consejo'] == _consejoSeleccionado)
          .toList();
    }

    if (_tipoVocero != 'Todos') {
      resultados = resultados.where((v) => v['tipo'] == _tipoVocero).toList();
    }

    resultados.sort((a, b) {
      final compConsejo = (a['consejo'] as String).compareTo(
        b['consejo'] as String,
      );
      if (compConsejo != 0) return compConsejo;
      final compVoceria = (a['voceria'] as String).compareTo(
        b['voceria'] as String,
      );
      if (compVoceria != 0) return compVoceria;
      if (a['tipo'] == 'Principal' && b['tipo'] != 'Principal') return -1;
      if (a['tipo'] != 'Principal' && b['tipo'] == 'Principal') return 1;
      return 0;
    });

    setState(() {
      _resultados = resultados;
      _busquedaRealizada = true;
    });
  }

  Future<void> _generarPdf() async {
    if (_resultados.isEmpty) return;

    setState(() => _generandoPdf = true);

    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(20),
        header: (context) => pw.Column(
          children: [
            pw.Text(
              'REPORTE DE VOCERIAS',
              style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
            ),
            pw.Text(
              'Fecha: ${DateTime.now().toString().substring(0, 10)}',
              style: pw.TextStyle(fontSize: 10),
            ),
            pw.SizedBox(height: 10),
          ],
        ),
        footer: (context) => pw.Text(
          'Pagina ${context.pageNumber} de ${context.pagesCount}',
          style: pw.TextStyle(fontSize: 8),
        ),
        build: (context) => [
          pw.Table.fromTextArray(
            headerStyle: pw.TextStyle(
              fontWeight: pw.FontWeight.bold,
              fontSize: 8,
            ),
            cellStyle: const pw.TextStyle(fontSize: 7),
            headerAlignment: pw.Alignment.center,
            cellAlignment: pw.Alignment.centerLeft,
            headers: [
              'Nombre y Apellido',
              'C.I.',
              'Telefono',
              'Voceria',
              'Consejo Comunal',
              'Tipo',
              'Votos',
            ],
            data: _resultados
                .map(
                  (r) => [
                    r['nombre'],
                    r['cedula'],
                    r['telefono'],
                    r['voceria'],
                    r['consejo'],
                    r['tipo'],
                    '${r['votos']}',
                  ],
                )
                .toList(),
          ),
        ],
      ),
    );

    setState(() => _generandoPdf = false);

    await Printing.layoutPdf(
      onLayout: (format) async => pdf.save(),
      name:
          'reporte_vocerias_${DateTime.now().toString().substring(0, 10)}.pdf',
    );
  }

  @override
  Widget build(BuildContext context) {
    final voceriasDisponibles = _obtenerVoceriasPorUnidad(_tipoUnidad);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Filtro de Vocerias'),
        backgroundColor: Colors.indigo[700],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.indigo[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.indigo[200]!),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.indigo, size: 20),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Selecciona los filtros y presiona BUSCAR',
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 1. TIPO DE UNIDAD
            _buildLabel('1. Tipo de Unidad'),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _tipoUnidad,
              decoration: _dropdownDecoration('Seleccionar unidad'),
              isExpanded: true,
              items: const [
                DropdownMenuItem(
                  value: 'Ejecutiva',
                  child: Text('Unidad Ejecutiva'),
                ),
                DropdownMenuItem(
                  value: 'Administrativa',
                  child: Text('Unidad Administrativa y Financiera'),
                ),
                DropdownMenuItem(
                  value: 'Contraloria',
                  child: Text('Unidad de Contraloria Social'),
                ),
                DropdownMenuItem(
                  value: 'Electoral',
                  child: Text('Unidad de Comision Electoral'),
                ),
                DropdownMenuItem(value: 'Adendum', child: Text('Adendum')),
              ],
              onChanged: (v) {
                setState(() {
                  _tipoUnidad = v;
                  _voceriaSeleccionada = null;
                  _seleccionarTodasVocerias = false;
                });
              },
            ),
            const SizedBox(height: 16),

            // 2. VOCERIA
            if (_tipoUnidad != null) ...[
              _buildLabel('2. Voceria'),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: _seleccionarTodasVocerias
                    ? 'TODAS'
                    : _voceriaSeleccionada,
                decoration: _dropdownDecoration('Seleccionar voceria'),
                isExpanded: true,
                items: [
                  const DropdownMenuItem(
                    value: 'TODAS',
                    child: Text(
                      'SELECCIONAR TODAS',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  ...voceriasDisponibles.map(
                    (v) => DropdownMenuItem(
                      value: v,
                      child: Text(v, style: const TextStyle(fontSize: 12)),
                    ),
                  ),
                ],
                onChanged: (v) {
                  setState(() {
                    if (v == 'TODAS') {
                      _seleccionarTodasVocerias = true;
                      _voceriaSeleccionada = null;
                    } else {
                      _seleccionarTodasVocerias = false;
                      _voceriaSeleccionada = v;
                    }
                  });
                },
              ),
              const SizedBox(height: 16),
            ],

            // 3. CONSEJO COMUNAL
            _buildLabel('3. Consejo Comunal'),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _consejoSeleccionado,
              decoration: _dropdownDecoration('Seleccionar consejo'),
              isExpanded: true,
              items: [
                const DropdownMenuItem(
                  value: 'Todos',
                  child: Text(
                    'TODOS LOS CONSEJOS',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                ..._consejosDisponibles.map(
                  (c) => DropdownMenuItem(
                    value: c,
                    child: Text(c, style: const TextStyle(fontSize: 12)),
                  ),
                ),
              ],
              onChanged: (v) => setState(() => _consejoSeleccionado = v),
            ),
            const SizedBox(height: 16),

            // 4. TIPO DE VOCERO
            _buildLabel('4. Tipo de Vocero'),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: _radioChip(
                    'Todos',
                    'Todos',
                    _tipoVocero,
                    (v) => setState(() => _tipoVocero = v),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _radioChip(
                    'Principal',
                    'Principal',
                    _tipoVocero,
                    (v) => setState(() => _tipoVocero = v),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _radioChip(
                    'Suplente',
                    'Suplente',
                    _tipoVocero,
                    (v) => setState(() => _tipoVocero = v),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // BUSCAR
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _tipoUnidad != null ? _buscar : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo[700],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.search),
                label: const Text(
                  'BUSCAR',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Resultados
            if (_busquedaRealizada) ...[
              Row(
                children: [
                  Text(
                    '${_resultados.length} resultado(s)',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[700],
                    ),
                  ),
                  const Spacer(),
                  if (_resultados.isNotEmpty)
                    TextButton.icon(
                      onPressed: _generandoPdf ? null : _generarPdf,
                      icon: _generandoPdf
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.picture_as_pdf, color: Colors.red),
                      label: Text(
                        _generandoPdf ? 'Generando...' : 'Descargar PDF',
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              _resultados.isEmpty
                  ? Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.orange[50],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.warning_amber,
                            color: Colors.orange,
                            size: 40,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'El consejo seleccionado no tiene voceros en esta voceria.',
                              style: TextStyle(color: Colors.orange[800]),
                            ),
                          ),
                        ],
                      ),
                    )
                  : SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        columnSpacing: 14,
                        headingRowColor: WidgetStateProperty.all(
                          Colors.indigo[50],
                        ),
                        columns: const [
                          DataColumn(
                            label: Text(
                              'Nombre y Apellido',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 11,
                              ),
                            ),
                          ),
                          DataColumn(
                            label: Text(
                              'C.I.',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 11,
                              ),
                            ),
                          ),
                          DataColumn(
                            label: Text(
                              'Telefono',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 11,
                              ),
                            ),
                          ),
                          DataColumn(
                            label: Text(
                              'Voceria',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 11,
                              ),
                            ),
                          ),
                          DataColumn(
                            label: Text(
                              'Consejo',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 11,
                              ),
                            ),
                          ),
                          DataColumn(
                            label: Text(
                              'Tipo',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 11,
                              ),
                            ),
                          ),
                          DataColumn(
                            label: Text(
                              'Votos',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ],
                        rows: _resultados.map((r) {
                          final esPrincipal = r['tipo'] == 'Principal';
                          return DataRow(
                            cells: [
                              DataCell(
                                SizedBox(
                                  width: 150,
                                  child: Text(
                                    r['nombre'],
                                    style: const TextStyle(fontSize: 10),
                                  ),
                                ),
                              ),
                              DataCell(
                                Text(
                                  r['cedula'],
                                  style: const TextStyle(fontSize: 10),
                                ),
                              ),
                              DataCell(
                                Text(
                                  r['telefono'],
                                  style: const TextStyle(fontSize: 10),
                                ),
                              ),
                              DataCell(
                                SizedBox(
                                  width: 120,
                                  child: Text(
                                    r['voceria'],
                                    style: const TextStyle(fontSize: 10),
                                  ),
                                ),
                              ),
                              DataCell(
                                SizedBox(
                                  width: 120,
                                  child: Text(
                                    r['consejo'],
                                    style: const TextStyle(fontSize: 10),
                                  ),
                                ),
                              ),
                              DataCell(
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: esPrincipal
                                        ? Colors.blue.withOpacity(0.1)
                                        : Colors.orange.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    r['tipo'],
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: esPrincipal
                                          ? Colors.blue
                                          : Colors.orange,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              DataCell(
                                Text(
                                  '${r['votos']}',
                                  style: const TextStyle(fontSize: 10),
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 14,
        color: Colors.indigo,
      ),
    );
  }

  InputDecoration _dropdownDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      filled: true,
      fillColor: Colors.grey[50],
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    );
  }

  Widget _radioChip(
    String label,
    String value,
    String grupo,
    Function(String) onChanged,
  ) {
    final selected = grupo == value;
    return GestureDetector(
      onTap: () => onChanged(value),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: selected ? Colors.indigo[100] : Colors.grey[100],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: selected ? Colors.indigo : Colors.grey[300]!,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: selected ? FontWeight.bold : FontWeight.normal,
              color: selected ? Colors.indigo[700] : Colors.grey[700],
            ),
          ),
        ),
      ),
    );
  }
}
