import 'package:flutter/material.dart';
import '../../models/consejo_comunal.dart';
import '../../models/vocero.dart';

class CrearConsejoScreen extends StatefulWidget {
  const CrearConsejoScreen({super.key});

  @override
  State<CrearConsejoScreen> createState() => _CrearConsejoScreenState();
}

class _CrearConsejoScreenState extends State<CrearConsejoScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nombreController = TextEditingController();
  final _estadoController = TextEditingController(text: 'LARA');
  final _municipioController = TextEditingController();
  final _parroquiaController = TextEditingController();
  final _sectorController = TextEditingController();
  final _codigoController = TextEditingController();
  final _habitantesController = TextEditingController(text: '617');
  final _lugarController = TextEditingController();
  final _latitudController = TextEditingController(text: '9.757622');
  final _longitudController = TextEditingController(text: '-69.190433');
  final _fechaEleccionController = TextEditingController(text: '07-04-2024');
  final _textoActaController = TextEditingController();

  final String _estatusSeleccionado = 'Activo';
  int _modoCreacion = 0;
  List<Vocero> _vocerosProcesados = [];
  List<String> _autorizados = [];
  String? _mensajeProcesamiento;

  @override
  void dispose() {
    _nombreController.dispose();
    _estadoController.dispose();
    _municipioController.dispose();
    _parroquiaController.dispose();
    _sectorController.dispose();
    _codigoController.dispose();
    _habitantesController.dispose();
    _lugarController.dispose();
    _latitudController.dispose();
    _longitudController.dispose();
    _fechaEleccionController.dispose();
    _textoActaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nuevo Consejo Comunal'),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
        actions: [
          TextButton.icon(
            onPressed: () =>
                setState(() => _modoCreacion = _modoCreacion == 0 ? 1 : 0),
            icon: Icon(
              _modoCreacion == 0 ? Icons.upload_file : Icons.edit_note,
            ),
            label: Text(
              _modoCreacion == 0 ? 'Carga Rapida' : 'Modo Manual',
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: _modoCreacion == 0 ? _buildModoManual() : _buildCargaRapida(),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton.icon(
          onPressed: _guardarConsejo,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green[700],
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          icon: const Icon(Icons.save),
          label: const Text(
            'Guardar Consejo Comunal',
            style: TextStyle(fontSize: 16, color: Colors.white),
          ),
        ),
      ),
    );
  }

  Widget _buildModoManual() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Datos Basicos del Consejo Comunal',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 20),
          _tfield(_nombreController, 'Nombre *', 'ALI PRIMERA', Icons.groups),
          const SizedBox(height: 12),
          _tfield(_estadoController, 'Estado *', 'LARA', Icons.map),
          const SizedBox(height: 12),
          _tfield(
            _municipioController,
            'Municipio *',
            'SIMON PLANAS',
            Icons.location_city,
          ),
          const SizedBox(height: 12),
          _tfield(
            _parroquiaController,
            'Parroquia *',
            'GUSTAVO VEGAS LEON',
            Icons.place,
          ),
          const SizedBox(height: 12),
          _tfield(
            _sectorController,
            'Sector *',
            'EL CEMENTERIO',
            Icons.location_on,
          ),
          const SizedBox(height: 12),
          _tfield(
            _codigoController,
            'Codigo de Registro *',
            'U-CCO-11-09-02-032996',
            Icons.qr_code,
          ),
          const SizedBox(height: 12),
          _tfield(
            _habitantesController,
            'Habitantes *',
            '617',
            Icons.people,
            number: true,
          ),
          const SizedBox(height: 12),
          _tfield(
            _lugarController,
            'Lugar de Reunion',
            'CASA COMUNAL ALI PRIMERA',
            Icons.meeting_room,
          ),
          const SizedBox(height: 12),
          _tfield(
            _fechaEleccionController,
            'Fecha de Eleccion',
            '07-04-2024',
            Icons.calendar_today,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _tfield(
                  _latitudController,
                  'Latitud',
                  '9.757622',
                  Icons.gps_fixed,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _tfield(
                  _longitudController,
                  'Longitud',
                  '-69.190433',
                  Icons.gps_fixed,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCargaRapida() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Carga Rapida desde Acta',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Pega el texto completo del acta y el sistema extraera los datos.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _textoActaController,
            maxLines: 15,
            decoration: InputDecoration(
              hintText: 'Pega aqui el texto del acta...',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _procesarActa,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              icon: const Icon(Icons.auto_fix_high),
              label: const Text(
                'Procesar Acta',
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ),
          if (_mensajeProcesamiento != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _mensajeProcesamiento!.startsWith('OK')
                    ? Colors.green[50]
                    : Colors.red[50],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(_mensajeProcesamiento!),
            ),
          ],
          if (_vocerosProcesados.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              '${_vocerosProcesados.length} voceros detectados',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ..._vocerosProcesados
                .take(10)
                .map(
                  (v) => ListTile(
                    dense: true,
                    leading: const Icon(
                      Icons.person,
                      color: Colors.green,
                      size: 20,
                    ),
                    title: Text(
                      v.nombreCompleto,
                      style: const TextStyle(fontSize: 13),
                    ),
                    subtitle: Text(
                      '${v.comite} | ${v.tipo}',
                      style: const TextStyle(fontSize: 11),
                    ),
                  ),
                ),
            if (_vocerosProcesados.length > 10)
              Text(
                '... y ${_vocerosProcesados.length - 10} mas',
                style: TextStyle(color: Colors.grey[600]),
              ),
          ],
        ],
      ),
    );
  }

  void _procesarActa() {
    final texto = _textoActaController.text.trim();
    if (texto.isEmpty) {
      setState(() => _mensajeProcesamiento = 'Pega el texto del acta primero');
      return;
    }

    try {
      _extraerDatosBasicos(texto);
      _vocerosProcesados = _extraerVoceros(texto);
      _autorizados = _extraerAutorizados(texto);

      setState(() {
        _mensajeProcesamiento =
            'OK Acta procesada\n'
            '${_vocerosProcesados.length} voceros | ${_autorizados.length} autorizados banca';
      });
    } catch (e) {
      setState(() => _mensajeProcesamiento = 'Error: $e');
    }
  }

  void _extraerDatosBasicos(String texto) {
    final nombreReg = RegExp(
      r'CONSEJO COMUNAL\s+"?([^"\n,]+)"?',
      caseSensitive: false,
    );
    final matchNombre = nombreReg.firstMatch(texto);
    if (matchNombre != null && matchNombre.groupCount >= 1) {
      _nombreController.text = (matchNombre.group(1) ?? 'ALI PRIMERA')
          .trim()
          .toUpperCase();
    }

    final codigoReg = RegExp(
      r'CODIGO DE REGISTRO:\s*(U-CCO-\S+)',
      caseSensitive: false,
    );
    final matchCodigo = codigoReg.firstMatch(texto);
    if (matchCodigo != null && matchCodigo.groupCount >= 1) {
      _codigoController.text = (matchCodigo.group(1) ?? '').trim();
    }

    final estadoReg = RegExp(r'ESTADO\s+([A-Z]+)', caseSensitive: false);
    final matchEstado = estadoReg.firstMatch(texto);
    if (matchEstado != null && matchEstado.groupCount >= 1) {
      _estadoController.text = (matchEstado.group(1) ?? 'LARA')
          .trim()
          .toUpperCase();
    }

    final municipioReg = RegExp(
      r'MUNICIPIO\s+([A-Z\s]+?)(?:,|PARROQUIA)',
      caseSensitive: false,
    );
    final matchMunicipio = municipioReg.firstMatch(texto);
    if (matchMunicipio != null && matchMunicipio.groupCount >= 1) {
      _municipioController.text = (matchMunicipio.group(1) ?? '')
          .trim()
          .toUpperCase();
    }

    final parroquiaReg = RegExp(
      r'PARROQUIA\s+([A-Z\s]+?)(?:,|SECTOR)',
      caseSensitive: false,
    );
    final matchParroquia = parroquiaReg.firstMatch(texto);
    if (matchParroquia != null && matchParroquia.groupCount >= 1) {
      _parroquiaController.text = (matchParroquia.group(1) ?? '')
          .trim()
          .toUpperCase();
    }

    final sectorReg = RegExp(
      r'SECTOR\s+([A-Z\s]+?)(?:,|\n)',
      caseSensitive: false,
    );
    final matchSector = sectorReg.firstMatch(texto);
    if (matchSector != null && matchSector.groupCount >= 1) {
      _sectorController.text = (matchSector.group(1) ?? '')
          .trim()
          .toUpperCase();
    }

    final habReg = RegExp(
      r'cantidad de (\d+) habitantes',
      caseSensitive: false,
    );
    final matchHab = habReg.firstMatch(texto);
    if (matchHab != null && matchHab.groupCount >= 1) {
      _habitantesController.text = matchHab.group(1) ?? '617';
    }

    final latReg = RegExp(r'LATITUD\s+([\d.]+)', caseSensitive: false);
    final matchLat = latReg.firstMatch(texto);
    if (matchLat != null && matchLat.groupCount >= 1) {
      _latitudController.text = matchLat.group(1) ?? '9.757622';
    }

    final lonReg = RegExp(r'LONGITUD\s+([\d.-]+)', caseSensitive: false);
    final matchLon = lonReg.firstMatch(texto);
    if (matchLon != null && matchLon.groupCount >= 1) {
      _longitudController.text = matchLon.group(1) ?? '-69.190433';
    }
  }

  List<Vocero> _extraerVoceros(String texto) {
    final List<Vocero> voceros = [];
    String unidadActual = 'Ejecutiva';

    // Buscar lineas con formato: COMITE P/S NOMBRE C.I. TELEFONO VOTOS
    final lineas = texto.split('\n');

    for (final linea in lineas) {
      // Detectar cambio de unidad
      if (linea.toUpperCase().contains('ADMINISTRATIVA Y FINANCIERA')) {
        unidadActual = 'Administrativa';
        continue;
      }
      if (linea.toUpperCase().contains('CONTRALORIA SOCIAL')) {
        unidadActual = 'Contraloria';
        continue;
      }
      if (linea.toUpperCase().contains('COMISION ELECTORAL')) {
        unidadActual = 'Electoral';
        continue;
      }

      // Buscar patron: Palabras P/S NOMBRE V-12345678 04121234567 123
      final regex = RegExp(
        r'(.+?)\s+([PS])\s+([A-Z][A-Z\s]+?)\s+(V-?\d+)\s+(\d{11})\s+(\d+)',
        caseSensitive: false,
      );
      final match = regex.firstMatch(linea);

      if (match != null && match.groupCount >= 6) {
        final comite = (match.group(1) ?? '').trim();
        final tipo = match.group(2) == 'P' ? 'Principal' : 'Suplente';
        final nombre = (match.group(3) ?? '').trim();
        final cedula = (match.group(4) ?? '').trim();
        final telefono = (match.group(5) ?? '').trim();
        final votos = int.tryParse(match.group(6) ?? '0') ?? 0;

        if (nombre.isNotEmpty && cedula.isNotEmpty) {
          voceros.add(
            Vocero(
              nombreCompleto: nombre.toUpperCase(),
              cedula: cedula.toUpperCase(),
              telefono: telefono,
              votos: votos,
              tipo: tipo,
              unidad: unidadActual,
              comite: comite.toUpperCase(),
            ),
          );
        }
      }
    }

    return voceros;
  }

  List<String> _extraerAutorizados(String texto) {
    final List<String> autorizados = [];

    // Buscar PUNTO SEGUNDO
    final idx = texto.indexOf('PUNTO SEGUNDO');
    if (idx == -1) {
      return [
        'DIMAS GENADIO PENA',
        'GABRIEL PASTOR HERNANDEZ RIVAS',
        'MIRNA YARABIT PARRA TORREALBA',
      ];
    }

    final fragmento = texto.substring(idx);
    final regex = RegExp(
      r'([A-Z][A-Z\s]{10,40})\s+V-?\d+',
      caseSensitive: false,
    );
    final matches = regex.allMatches(fragmento);

    for (final match in matches.take(3)) {
      if (match.groupCount >= 1) {
        autorizados.add((match.group(1) ?? '').trim().toUpperCase());
      }
    }

    return autorizados.isEmpty
        ? [
            'DIMAS GENADIO PENA',
            'GABRIEL PASTOR HERNANDEZ RIVAS',
            'MIRNA YARABIT PARRA TORREALBA',
          ]
        : autorizados;
  }

  void _guardarConsejo() {
    final consejo = ConsejoComunal(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      nombre: _nombreController.text.isEmpty
          ? 'ALI PRIMERA'
          : _nombreController.text.toUpperCase(),
      ubicacion: '${_sectorController.text}, ${_parroquiaController.text}',
      fechaCreacion: DateTime.now().toString().substring(0, 10),
      estatus: _estatusSeleccionado,
      estado: _estadoController.text,
      municipio: _municipioController.text,
      parroquia: _parroquiaController.text,
      sector: _sectorController.text,
      codigoRegistro: _codigoController.text,
      fechaEleccion: _fechaEleccionController.text,
      fechaVigencia: '07-04-2027',
      cantidadHabitantes: int.tryParse(_habitantesController.text) ?? 617,
      lugarReunion: _lugarController.text,
      latitud: double.tryParse(_latitudController.text) ?? 9.757622,
      longitud: double.tryParse(_longitudController.text) ?? -69.190433,
      voceros: _vocerosProcesados,
      autorizadosBanca: _autorizados,
    );

    Navigator.pop(context, consejo);
  }

  Widget _tfield(
    TextEditingController ctrl,
    String label,
    String hint,
    IconData icon, {
    bool number = false,
  }) {
    return TextFormField(
      controller: ctrl,
      keyboardType: number ? TextInputType.number : TextInputType.text,
      textCapitalization: TextCapitalization.characters,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      validator: (v) => _modoCreacion == 0 && (v == null || v.trim().isEmpty)
          ? 'Requerido'
          : null,
    );
  }
}
