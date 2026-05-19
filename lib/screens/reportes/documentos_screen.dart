import 'package:flutter/material.dart';
import 'package:printing/printing.dart';
import 'package:flutter/services.dart' show rootBundle;
import '../home_screen.dart';

class DocumentosScreen extends StatefulWidget {
  const DocumentosScreen({super.key});

  @override
  State<DocumentosScreen> createState() => _DocumentosScreenState();
}

class _DocumentosScreenState extends State<DocumentosScreen> {
  static const Map<String, Map<String, String>> _rutas = {
    'ALI PRIMERA': {
      'ACTA':
          'assets/documentos/ALI_PRIMERA/ACTA_CONSTITUTIVA/Acta_Constitutiva_Ali_Primera_20242027.pdf',
      'CERTIFICADO':
          'assets/documentos/ALI_PRIMERA/CERTIFICADO_REGISTRO/Certificado_de_registro_CC_ALI_PRIMERA_20242027.pdf',
      'ADENDUM':
          'assets/documentos/ALI_PRIMERA/ADENDUM/Ali_primera_Adendum.pdf',
    },
    'BRISA DEL PEDREGAL': {
      'ACTA':
          'assets/documentos/BRISA_DEL_PEDREGAL/ACTA_CONSTITUTIVA/Acta_Constitutiva_Brisas_de_Pedregal_20242027.pdf',
      'CERTIFICADO':
          'assets/documentos/BRISA_DEL_PEDREGAL/CERTIFICADO_REGISTRO/Certificado_de_registro_CC_BRISA_DEL_PEDREGAL_20242027.pdf',
      'ADENDUM':
          'assets/documentos/BRISA_DEL_PEDREGAL/ADENDUM/Brisas_del_Pedregal_Adendum.pdf',
    },
    'ANTONIO JOSE DE SUCRE': {
      'ACTA':
          'assets/documentos/ANTONIO_JOSE_DE_SUCRE/ACTA_CONSTITUTIVA/Acta_Constitutiva_CC_Antonio_Jose_de_Sucre_20242027.pdf',
      'CERTIFICADO':
          'assets/documentos/ANTONIO_JOSE_DE_SUCRE/CERTIFICADO_REGISTRO/Certificado_de_registro_CC_ANTONIO_JOSE_DE_SUCRE_20242027.pdf',
      'ADENDUM':
          'assets/documentos/ANTONIO_JOSE_DE_SUCRE/ADENDUM/Antonio_jose_de_sucre_adendum.pdf',
    },
    'CAJA DE AGUA': {
      'ACTA':
          'assets/documentos/CAJA_DE_AGUA/ACTA_CONSTITUTIVA/Acta_Constitutiva_CC_Caja_de_Agua_20242027.pdf',
      'CERTIFICADO':
          'assets/documentos/CAJA_DE_AGUA/CERTIFICADO_REGISTRO/Certificado_de_registro_CC_CAJA_DE_AGUA_20242027.pdf',
      'ADENDUM':
          'assets/documentos/CAJA_DE_AGUA/ADENDUM/Caja_de_agua_Adendum.pdf',
    },
    'CUATRO COBRES': {
      'ACTA':
          'assets/documentos/CUATRO_COBRES/ACTA_CONSTITUTIVA/Acta_Constitutiva_CC_Cuatro_Cobres_20242027.pdf',
      'CERTIFICADO':
          'assets/documentos/CUATRO_COBRES/CERTIFICADO_REGISTRO/Certificado_de_registro_CC_CUATRO_COBRES_20242027.pdf',
      'ADENDUM': '',
    },
    'EZEQUIEL ZAMORA': {
      'ACTA':
          'assets/documentos/EZEQUIEL_ZAMORA/ACTA_CONSTITUTIVA/Acta_Constitutiva_CC_Ezequiel_Zamora_20242027.pdf',
      'CERTIFICADO':
          'assets/documentos/EZEQUIEL_ZAMORA/CERTIFICADO_REGISTRO/Certificado_de_registro_CC_EZEQUIEL_ZAMORA_20242027.pdf',
      'ADENDUM':
          'assets/documentos/EZEQUIEL_ZAMORA/ADENDUM/Ezequiel_Zamora_Adendum_2.pdf',
    },
    'EL CACAO': {
      'ACTA':
          'assets/documentos/EL_CACAO/ACTA_CONSTITUTIVA/Acta_Constitutiva_El_Cacao_20242027.pdf',
      'CERTIFICADO':
          'assets/documentos/EL_CACAO/CERTIFICADO_REGISTRO/Certificado_de_registro_CC_EL_CACAO_20242027.pdf',
      'ADENDUM': '',
    },
    'EL ESFUERZO 2021': {
      'ACTA':
          'assets/documentos/EL_ESFUERZO_2021/ACTA_CONSTITUTIVA/Acta_Constitutiva_El_Esfuerzo_2021_20242027.pdf',
      'CERTIFICADO':
          'assets/documentos/EL_ESFUERZO_2021/CERTIFICADO_REGISTRO/Certificado_de_registro_CC_El_Esfuerzo_2021_20242027.pdf',
      'ADENDUM': '',
    },
    'EL MOTOR': {
      'ACTA':
          'assets/documentos/EL_MOTOR/ACTA_CONSTITUTIVA/Acta_Constitutiva_El_Motor_20242027.pdf',
      'CERTIFICADO':
          'assets/documentos/EL_MOTOR/CERTIFICADO_REGISTRO/Certificado_de_registro_CC_EL_MOTOR_20242027.pdf',
      'ADENDUM': 'assets/documentos/EL_MOTOR/ADENDUM/El_motor_Adendum.pdf',
    },
    'PUEBLO ABAJO': {
      'ACTA':
          'assets/documentos/PUEBLO_ABAJO/ACTA_CONSTITUTIVA/Acta_Constitutiva_PUEBLO_ABAJO_20242027.pdf',
      'CERTIFICADO':
          'assets/documentos/PUEBLO_ABAJO/CERTIFICADO_REGISTRO/Certificado_de_registro_CC_PUEBLO_ABAJO_20242027.pdf',
      'ADENDUM':
          'assets/documentos/PUEBLO_ABAJO/ADENDUM/Pueblo_abajo_Adendum.pdf',
    },
    'LOS JABILLOS': {
      'ACTA':
          'assets/documentos/LOS_JABILLOS/ACTA_CONSTITUTIVA/Acta_Constitutiva_Los_jabillos_I.pdf',
      'CERTIFICADO': '',
      'ADENDUM': '',
    },
    'LOS JABILLOS 2': {
      'ACTA':
          'assets/documentos/LOS_JABILLOS_2/ACTA_CONSTITUTIVA/Acta_Constitutiva_Jabillos_II.pdf',
      'CERTIFICADO': '',
      'ADENDUM':
          'assets/documentos/LOS_JABILLOS_2/ADENDUM/Jabillos_II_Adendum.pdf',
    },
    'CHAVEZ VIVE': {
      'ACTA':
          'assets/documentos/CHAVEZ_VIVE/ACTA_CONSTITUTIVA/Acta_Constitutiva_Chavez_vive.pdf',
      'CERTIFICADO': '',
      'ADENDUM': '',
    },
  };

  Future<void> _verPdf(String nombreConsejo, String tipo) async {
    final ruta = _rutas[nombreConsejo]?[tipo] ?? '';

    if (ruta.isEmpty) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Documento no disponible'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    try {
      final pdfBytes = await rootBundle.load(ruta);
      if (!mounted) return;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => Scaffold(
            appBar: AppBar(
              title: Text('$tipo - $nombreConsejo'),
              backgroundColor: Colors.red[700],
              foregroundColor: Colors.white,
            ),
            body: PdfPreview(
              build: (format) => pdfBytes.buffer.asUint8List(),
              canChangePageFormat: false,
              canDebug: false,
            ),
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Error al cargar documento'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final consejos = ConsejosStore.consejos;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Documentos'),
        backgroundColor: Colors.red[700],
        foregroundColor: Colors.white,
      ),
      body: consejos.isEmpty
          ? const Center(child: Text('No hay consejos migrados'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: consejos.length,
              itemBuilder: (context, index) {
                final c = consejos[index];
                final docs = _rutas[c.nombre] ?? {};

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ExpansionTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.red[100],
                      child: const Icon(Icons.folder, color: Colors.red),
                    ),
                    title: Text(
                      c.nombre,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      'Cod: ${c.codigoRegistro}',
                      style: const TextStyle(fontSize: 11),
                    ),
                    children: [
                      _docItem(
                        'Acta Constitutiva',
                        docs['ACTA']?.isNotEmpty == true,
                        () => _verPdf(c.nombre, 'ACTA'),
                      ),
                      _docItem(
                        'Certificado de Registro',
                        docs['CERTIFICADO']?.isNotEmpty == true,
                        () => _verPdf(c.nombre, 'CERTIFICADO'),
                      ),
                      _docItem(
                        'Adendum',
                        docs['ADENDUM']?.isNotEmpty == true,
                        () => _verPdf(c.nombre, 'ADENDUM'),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ),
                );
              },
            ),
    );
  }

  Widget _docItem(String titulo, bool disponible, VoidCallback onTap) {
    return ListTile(
      leading: Icon(
        disponible ? Icons.check_circle : Icons.cancel,
        color: disponible ? Colors.green : Colors.grey,
        size: 22,
      ),
      title: Text(titulo, style: const TextStyle(fontSize: 13)),
      trailing: Icon(
        disponible ? Icons.visibility : Icons.lock,
        size: 18,
        color: disponible ? Colors.blue : Colors.grey,
      ),
      onTap: onTap,
    );
  }
}
