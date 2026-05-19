import 'package:flutter/material.dart';
import '../../models/vocero.dart';
import '../../database/adendum_ali_primera.dart';
import '../../database/adendum_el_motor.dart';
import '../../database/adendum_caja_agua.dart';
import '../../database/adendum_pueblo_abajo.dart';
import '../../database/adendum_cuatro_cobres.dart';
import '../../database/adendum_brisa_pedregal.dart';
import '../../database/adendum_ezequiel_zamora.dart';
import '../../database/adendum_los_jabillos_2.dart';
import '../../database/adendum_antonio_jose_sucre.dart';

class AdendumScreen extends StatelessWidget {
  final String nombreConsejo;

  const AdendumScreen({super.key, required this.nombreConsejo});

  List<Vocero> _obtenerAdendum() {
    switch (nombreConsejo) {
      case 'ALI PRIMERA':
        return AdendumAliPrimera.voceros();
      case 'EL MOTOR':
        return AdendumElMotor.voceros();
      case 'CAJA DE AGUA':
        return AdendumCajaAgua.voceros();
      case 'PUEBLO ABAJO':
        return AdendumPuebloAbajo.voceros();
      case 'CUATRO COBRES':
        return AdendumCuatroCobres.voceros();
      case 'BRISA DEL PEDREGAL':
        return AdendumBrisaPedregal.voceros();
      case 'EZEQUIEL ZAMORA':
        return AdendumEzequielZamora.voceros();
      case 'LOS JABILLOS 2':
        return AdendumLosJabillos2.voceros();
      case 'ANTONIO JOSE DE SUCRE':
        return AdendumAntonioJoseSucre.voceros();
      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    final voceros = _obtenerAdendum();

    final Map<String, List<Vocero>> porComite = {};
    for (final v in voceros) {
      if (!porComite.containsKey(v.comite)) {
        porComite[v.comite] = [];
      }
      porComite[v.comite]!.add(v);
    }

    for (final entry in porComite.entries) {
      entry.value.sort((a, b) {
        if (a.tipo == 'Principal') return -1;
        if (b.tipo == 'Principal') return 1;
        return 0;
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Adendum - $nombreConsejo'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      body: voceros.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.note_add_outlined,
                    size: 80,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No hay adendum disponible',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Este consejo no tiene voceros adicionales registrados',
                    style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: porComite.length,
              itemBuilder: (context, index) {
                final comite = porComite.keys.elementAt(index);
                final vocerosComite = porComite[comite]!;
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blue[700],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            comite,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        ...vocerosComite.map((vocero) {
                          final esPrincipal = vocero.tipo == 'Principal';
                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: esPrincipal
                                  ? Colors.blue[50]
                                  : Colors.orange[50],
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: esPrincipal
                                    ? Colors.blue[200]!
                                    : Colors.orange[200]!,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      esPrincipal
                                          ? Icons.person
                                          : Icons.person_outline,
                                      color: esPrincipal
                                          ? Colors.blue
                                          : Colors.orange,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: esPrincipal
                                            ? Colors.blue
                                            : Colors.orange,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        vocero.tipo,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                _dato(
                                  'Nombre y Apellido',
                                  vocero.nombreCompleto,
                                ),
                                const SizedBox(height: 4),
                                _dato('C.I.', vocero.cedula),
                                const SizedBox(height: 4),
                                _dato('Telefono', vocero.telefono),
                                const SizedBox(height: 4),
                                _dato('Votos', '${vocero.votos}'),
                                const SizedBox(height: 4),
                                _dato('Comite', vocero.comite),
                              ],
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }

  Widget _dato(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 130,
          child: Text(
            '$label:',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
              color: Colors.grey[700],
            ),
          ),
        ),
        Expanded(child: Text(value, style: const TextStyle(fontSize: 13))),
      ],
    );
  }
}
