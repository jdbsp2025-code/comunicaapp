import 'package:flutter/services.dart' show rootBundle;

void testAsset() async {
  try {
    // Prueba con el primer archivo de ALI PRIMERA
    await rootBundle.load(
      'assets/documentos/ALI_PRIMERA/ACTA_CONSTITUTIVA/Acta Constitutiva Ali Primera 2024-2027.pdf',
    );
    // ignore: empty_catches
  } catch (e) {}
}
