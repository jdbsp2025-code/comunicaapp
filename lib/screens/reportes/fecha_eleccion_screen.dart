import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../home_screen.dart';

class FechaEleccionScreen extends StatelessWidget {
  const FechaEleccionScreen({super.key});

  String _tiempoRestante(String fechaVigencia) {
    try {
      final partes = fechaVigencia.split('-');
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
      return 'N/D';
    }
  }

  Future<void> _generarPdf(BuildContext context) async {
    final pdf = pw.Document();
    final consejos = ConsejosStore.consejos;

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(20),
        header: (context) => pw.Column(
          children: [
            pw.Text(
              'REPORTE - FECHAS Y VIGENCIA',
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
              fontSize: 8,
            ),
            cellStyle: const pw.TextStyle(fontSize: 7),
            headers: [
              'Consejo Comunal',
              'F. Eleccion',
              'F. Vencimiento',
              'Tiempo Restante',
              'Habitantes',
              'Estado',
            ],
            data: consejos
                .map(
                  (c) => [
                    c.nombre,
                    c.fechaEleccion,
                    c.fechaVigencia,
                    _tiempoRestante(c.fechaVigencia),
                    '${c.cantidadHabitantes}',
                    c.estatus,
                  ],
                )
                .toList(),
          ),
        ],
      ),
    );

    await Printing.layoutPdf(
      onLayout: (format) async => pdf.save(),
      name: 'fechas_vigencia.pdf',
    );
  }

  @override
  Widget build(BuildContext context) {
    final consejos = ConsejosStore.consejos;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Fechas y Vigencia'),
        backgroundColor: Colors.orange[700],
        foregroundColor: Colors.white,
        actions: [
          if (consejos.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.picture_as_pdf),
              onPressed: () => _generarPdf(context),
              tooltip: 'Descargar PDF',
            ),
        ],
      ),
      body: consejos.isEmpty
          ? const Center(child: Text('No hay consejos migrados'))
          : SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: const [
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
                      'Eleccion',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'Vence',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'Tiempo Restante',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'Hab',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ],
                rows: consejos.map((c) {
                  final tiempo = _tiempoRestante(c.fechaVigencia);
                  final vencido = tiempo == 'VENCIDO';
                  return DataRow(
                    cells: [
                      DataCell(
                        Text(c.nombre, style: const TextStyle(fontSize: 11)),
                      ),
                      DataCell(
                        Text(
                          c.fechaEleccion,
                          style: const TextStyle(fontSize: 11),
                        ),
                      ),
                      DataCell(
                        Text(
                          c.fechaVigencia,
                          style: const TextStyle(fontSize: 11),
                        ),
                      ),
                      DataCell(
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: vencido ? Colors.red[50] : Colors.green[50],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            tiempo,
                            style: TextStyle(
                              fontSize: 10,
                              color: vencido ? Colors.red : Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      DataCell(
                        Text(
                          '${c.cantidadHabitantes}',
                          style: const TextStyle(fontSize: 11),
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
    );
  }
}
