class ConsejoComunal {
  final String id;
  final String nombre;
  final String ubicacion;
  final String voceroPrincipal;
  final String telefonoVocero;
  final int cantidadFamilias;
  final String fechaCreacion;
  final String estatus;
  final List<String> proyectos;
  final int cantidadIntegrantes;

  // Campos adicionales para el acta
  final String estado;
  final String municipio;
  final String parroquia;
  final String sector;
  final String codigoRegistro;
  final String fechaEleccion;
  final String fechaVigencia;
  final int cantidadHabitantes;
  final String lugarReunion;
  final double latitud;
  final double longitud;
  final List<dynamic> voceros;
  final List<String> autorizadosBanca;

  ConsejoComunal({
    required this.id,
    required this.nombre,
    required this.ubicacion,
    this.voceroPrincipal = '',
    this.telefonoVocero = '',
    this.cantidadFamilias = 0,
    required this.fechaCreacion,
    this.estatus = 'Activo',
    this.proyectos = const [],
    this.cantidadIntegrantes = 0,
    this.estado = '',
    this.municipio = '',
    this.parroquia = '',
    this.sector = '',
    this.codigoRegistro = '',
    this.fechaEleccion = '',
    this.fechaVigencia = '',
    this.cantidadHabitantes = 0,
    this.lugarReunion = '',
    this.latitud = 0.0,
    this.longitud = 0.0,
    this.voceros = const [],
    this.autorizadosBanca = const [],
  });
}
