import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../../models/vocero.dart';
import '../home_screen.dart';

class VocerosBancaScreen extends StatelessWidget {
  const VocerosBancaScreen({super.key});

  List<Map<String, String>> _obtenerAutorizados() {
    final autorizados = <Map<String, String>>[];
    for (final consejo in ConsejosStore.consejos) {
      // Buscar voceros de Administrativa que coincidan con los autorizados
      for (final vocero in consejo.voceros) {
        if (vocero is Vocero && vocero.unidad == 'Administrativa') {
          if (consejo.autorizadosBanca.contains(vocero.nombreCompleto)) {
            autorizados.add({
              'nombre': vocero.nombreCompleto,
              'cedula': vocero.cedula,
              'telefono': vocero.telefono,
              'consejo': consejo.nombre,
              'tipo': vocero.tipo,
            });
          }
        }
      }
    }
    return autorizados;
  }

  Future<void> _generarPdf(BuildContext context) async {
    final pdf = pw.Document();
    final autorizados = _obtenerAutorizados();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(20),
        header: (context) => pw.Column(
          children: [
            pw.Text(
              'REPORTE - VOCEROS AUTORIZADOS PARA BANCA',
              style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
            ),
            pw.Text('Fecha: ${DateTime.now().toString().substring(0, 10)}'),
            pw.SizedBox(height: 10),
          ],
        ),
        build: (context) => [
          pw.Table.fromTextArray(
            headerStyle: pw.TextStyle(
              fontWeight: pw.FontWeight.bold,
              fontSize: 9,
            ),
            cellStyle: const pw.TextStyle(fontSize: 8),
            headers: [
              'Nombre y Apellido',
              'C.I.',
              'Telefono',
              'Consejo Comunal',
              'Tipo',
            ],
            data: autorizados
                .map(
                  (a) => [
                    a['nombre']!,
                    a['cedula']!,
                    a['telefono']!,
                    a['consejo']!,
                    a['tipo']!,
                  ],
                )
                .toList(),
          ),
        ],
      ),
    );

    await Printing.layoutPdf(
      onLayout: (format) async => pdf.save(),
      name: 'voceros_banca.pdf',
    );
  }

  @override
  Widget build(BuildContext context) {
    final autorizados = _obtenerAutorizados();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Voceros Autorizados Banca'),
        backgroundColor: Colors.purple[700],
        foregroundColor: Colors.white,
        actions: [
          if (autorizados.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.picture_as_pdf),
              onPressed: () => _generarPdf(context),
              tooltip: 'Descargar PDF',
            ),
        ],
      ),
      body: autorizados.isEmpty
          ? const Center(child: Text('No hay autorizados registrados'))
          : SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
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
                ],
                rows: autorizados
                    .map(
                      (a) => DataRow(
                        cells: [
                          DataCell(
                            Text(
                              a['nombre']!,
                              style: const TextStyle(fontSize: 10),
                            ),
                          ),
                          DataCell(
                            Text(
                              a['cedula']!,
                              style: const TextStyle(fontSize: 10),
                            ),
                          ),
                          DataCell(
                            Text(
                              a['telefono']!,
                              style: const TextStyle(fontSize: 10),
                            ),
                          ),
                          DataCell(
                            Text(
                              a['consejo']!,
                              style: const TextStyle(fontSize: 10),
                            ),
                          ),
                          DataCell(
                            Text(
                              a['tipo']!,
                              style: const TextStyle(fontSize: 10),
                            ),
                          ),
                        ],
                      ),
                    )
                    .toList(),
              ),
            ),
    );
  }
}
