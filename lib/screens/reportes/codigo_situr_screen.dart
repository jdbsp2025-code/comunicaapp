import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../home_screen.dart';

class CodigoSiturScreen extends StatelessWidget {
  const CodigoSiturScreen({super.key});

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
              'REPORTE - CODIGOS SITUR',
              style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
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
              'Consejo Comunal',
              'Codigo SITUR',
              'Sector',
              'Municipio',
              'Parroquia',
              'Estado',
            ],
            data: consejos
                .map(
                  (c) => [
                    c.nombre,
                    c.codigoRegistro,
                    c.sector,
                    c.municipio,
                    c.parroquia,
                    c.estado,
                  ],
                )
                .toList(),
          ),
        ],
      ),
    );

    await Printing.layoutPdf(
      onLayout: (format) async => pdf.save(),
      name: 'codigos_situr.pdf',
    );
  }

  @override
  Widget build(BuildContext context) {
    final consejos = ConsejosStore.consejos;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Codigos SITUR'),
        backgroundColor: Colors.blue[700],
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
          : Scrollbar(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SingleChildScrollView(
                  child: DataTable(
                    columnSpacing: 20,
                    headingRowColor: WidgetStateProperty.all(Colors.blue[50]),
                    columns: const [
                      DataColumn(
                        label: Text(
                          'Consejo Comunal',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Codigo SITUR',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Sector',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Municipio',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Parroquia',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Estado',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                    rows: consejos
                        .map(
                          (c) => DataRow(
                            cells: [
                              DataCell(Text(c.nombre)),
                              DataCell(Text(c.codigoRegistro)),
                              DataCell(Text(c.sector)),
                              DataCell(Text(c.municipio)),
                              DataCell(Text(c.parroquia)),
                              DataCell(Text(c.estado)),
                            ],
                          ),
                        )
                        .toList(),
                  ),
                ),
              ),
            ),
    );
  }
}
