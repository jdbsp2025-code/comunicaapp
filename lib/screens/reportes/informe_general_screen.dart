import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../home_screen.dart';

class InformeGeneralScreen extends StatelessWidget {
  const InformeGeneralScreen({super.key});

  // Datos completos de los 15 consejos
  List<Map<String, dynamic>> _listaCompleta() {
    return [
      {
        'numero': '1',
        'nombre': 'ALI PRIMERA',
        'acta': true,
        'adendum': true,
        'certificado': true,
      },
      {
        'numero': '2',
        'nombre': 'BRISA DEL PEDREGAL',
        'acta': true,
        'adendum': true,
        'certificado': true,
      },
      {
        'numero': '3',
        'nombre': 'ANTONIO JOSE DE SUCRE',
        'acta': true,
        'adendum': true,
        'certificado': true,
      },
      {
        'numero': '4',
        'nombre': 'CAJA DE AGUA',
        'acta': true,
        'adendum': true,
        'certificado': true,
      },
      {
        'numero': '5',
        'nombre': 'CUATRO COBRES',
        'acta': true,
        'adendum': true,
        'certificado': true,
      },
      {
        'numero': '6',
        'nombre': 'EZEQUIEL ZAMORA',
        'acta': true,
        'adendum': true,
        'certificado': true,
      },
      {
        'numero': '7',
        'nombre': 'EL CACAO',
        'acta': true,
        'adendum': false,
        'certificado': true,
      },
      {
        'numero': '8',
        'nombre': 'EL ESFUERZO 2021',
        'acta': true,
        'adendum': false,
        'certificado': true,
      },
      {
        'numero': '9',
        'nombre': 'EL MOTOR',
        'acta': true,
        'adendum': true,
        'certificado': true,
      },
      {
        'numero': '10',
        'nombre': 'PUEBLO ABAJO',
        'acta': true,
        'adendum': true,
        'certificado': true,
      },
      {
        'numero': '11',
        'nombre': 'LA MORA',
        'acta': false,
        'adendum': false,
        'certificado': false,
      },
      {
        'numero': '12',
        'nombre': 'TORRELLERO',
        'acta': false,
        'adendum': false,
        'certificado': false,
      },
      {
        'numero': '13',
        'nombre': 'CHAVEZ VIVE',
        'acta': true,
        'adendum': false,
        'certificado': false,
      },
      {
        'numero': '14',
        'nombre': 'LOS JABILLOS',
        'acta': true,
        'adendum': false,
        'certificado': false,
      },
      {
        'numero': '15',
        'nombre': 'LOS JABILLOS 2',
        'acta': true,
        'adendum': true,
        'certificado': false,
      },
    ];
  }

  Future<void> _generarPdf(BuildContext context) async {
    final pdf = pw.Document();
    final consejos = ConsejosStore.consejos;
    final lista = _listaCompleta();

    final totalConsejos = 15;
    final cargados = consejos.length;
    final totalVoceros = consejos.fold<int>(
      0,
      (sum, c) => sum + c.voceros.length,
    );
    final totalHabitantes = consejos.fold<int>(
      0,
      (sum, c) => sum + c.cantidadHabitantes,
    );
    final conActa = lista.where((c) => c['acta'] == true).length;
    final conAdendum = lista.where((c) => c['adendum'] == true).length;
    final conCertificado = lista.where((c) => c['certificado'] == true).length;

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(20),
        header: (context) => pw.Column(
          children: [
            pw.Text(
              'INFORME GENERAL - COMUNICAAPP',
              style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
            ),
            pw.Text('Fecha: ${DateTime.now().toString().substring(0, 10)}'),
            pw.SizedBox(height: 10),
          ],
        ),
        build: (context) => [
          pw.Text(
            'RESUMEN',
            style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 8),
          pw.Table.fromTextArray(
            headerStyle: pw.TextStyle(
              fontWeight: pw.FontWeight.bold,
              fontSize: 9,
            ),
            cellStyle: const pw.TextStyle(fontSize: 9),
            headers: ['Indicador', 'Valor'],
            data: [
              ['Consejos Cargados', '$cargados/$totalConsejos'],
              ['Voceros Totales', '$totalVoceros'],
              ['Habitantes Totales', '$totalHabitantes'],
              ['Actas Cargadas', '$conActa/$totalConsejos'],
              ['Certificados Cargados', '$conCertificado/$totalConsejos'],
              ['Adendums Cargados', '$conAdendum/$totalConsejos'],
            ],
          ),
          pw.SizedBox(height: 16),
          pw.Text(
            'ESTADO POR CONSEJO COMUNAL',
            style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 8),
          pw.Table.fromTextArray(
            headerStyle: pw.TextStyle(
              fontWeight: pw.FontWeight.bold,
              fontSize: 7,
            ),
            cellStyle: const pw.TextStyle(fontSize: 7),
            headers: [
              '#',
              'Consejo Comunal',
              'Acta',
              'Certificado',
              'Adendum',
              'Cargado',
            ],
            data: lista
                .map(
                  (c) => [
                    c['numero'].toString(),
                    c['nombre'].toString(),
                    c['acta'] == true ? 'SI' : 'NO',
                    c['certificado'] == true ? 'SI' : 'NO',
                    c['adendum'] == true ? 'SI' : 'NO',
                    consejos.any((co) => co.nombre == c['nombre'])
                        ? 'SI'
                        : 'NO',
                  ],
                )
                .toList(),
          ),
        ],
      ),
    );

    await Printing.layoutPdf(
      onLayout: (format) async => pdf.save(),
      name: 'informe_general_${DateTime.now().toString().substring(0, 10)}.pdf',
    );
  }

  @override
  Widget build(BuildContext context) {
    final consejos = ConsejosStore.consejos;
    final lista = _listaCompleta();

    final totalConsejos = 15;
    final cargados = consejos.length;
    final totalVoceros = consejos.fold<int>(
      0,
      (sum, c) => sum + c.voceros.length,
    );
    final totalHabitantes = consejos.fold<int>(
      0,
      (sum, c) => sum + c.cantidadHabitantes,
    );
    final conActa = lista.where((c) => c['acta'] == true).length;
    final conAdendum = lista.where((c) => c['adendum'] == true).length;
    final conCertificado = lista.where((c) => c['certificado'] == true).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Informe General'),
        backgroundColor: Colors.teal[700],
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            onPressed: () => _generarPdf(context),
            tooltip: 'Descargar PDF',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Resumen
            Card(
              color: Colors.teal[50],
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text(
                      'RESUMEN GENERAL',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      runSpacing: 12,
                      children: [
                        _estadistica(
                          '$cargados/$totalConsejos',
                          'Cargados',
                          Colors.blue,
                        ),
                        _estadistica('$totalVoceros', 'Voceros', Colors.green),
                        _estadistica(
                          '$totalHabitantes',
                          'Habitantes',
                          Colors.orange,
                        ),
                        _estadistica(
                          '$conActa/$totalConsejos',
                          'Actas',
                          Colors.indigo,
                        ),
                        _estadistica(
                          '$conCertificado/$totalConsejos',
                          'Certificados',
                          Colors.purple,
                        ),
                        _estadistica(
                          '$conAdendum/$totalConsejos',
                          'Adendums',
                          Colors.teal,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Estado por consejo
            const Text(
              'ESTADO DE CONSEJOS COMUNALES',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columnSpacing: 10,
                headingRowColor: WidgetStateProperty.all(Colors.teal[50]),
                columns: const [
                  DataColumn(
                    label: Text(
                      '#',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'Consejo Comunal',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'Acta',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'Certif.',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'Adendum',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'Estado',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ],
                rows: lista.map((item) {
                  final cargado = consejos.any(
                    (c) => c.nombre == item['nombre'],
                  );
                  return DataRow(
                    cells: [
                      DataCell(
                        Text(
                          item['numero'].toString(),
                          style: const TextStyle(fontSize: 10),
                        ),
                      ),
                      DataCell(
                        SizedBox(
                          width: 120,
                          child: Text(
                            item['nombre'].toString(),
                            style: TextStyle(
                              fontSize: 10,
                              color: cargado ? Colors.black : Colors.grey,
                            ),
                          ),
                        ),
                      ),
                      DataCell(_icono(item['acta'] == true)),
                      DataCell(_icono(item['certificado'] == true)),
                      DataCell(_icono(item['adendum'] == true)),
                      DataCell(
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: cargado ? Colors.green[50] : Colors.red[50],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            cargado ? 'Cargado' : 'Pendiente',
                            style: TextStyle(
                              fontSize: 9,
                              color: cargado ? Colors.green : Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _icono(bool valor) {
    return Icon(
      valor ? Icons.check_circle : Icons.cancel,
      color: valor ? Colors.green : Colors.red,
      size: 18,
    );
  }

  Widget _estadistica(String valor, String label, Color color) {
    return SizedBox(
      width: 100,
      child: Column(
        children: [
          Text(
            valor,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            style: TextStyle(fontSize: 10, color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
