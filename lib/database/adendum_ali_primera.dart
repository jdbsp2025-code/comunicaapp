import '../models/vocero.dart';

class AdendumAliPrimera {
  static List<Vocero> voceros() {
    return [
      // Comité de Legislación
      Vocero(
        nombreCompleto: 'ZONIA RAMONA PEÑA',
        cedula: 'V-7389968',
        telefono: '04245326494',
        votos: 35,
        tipo: 'Principal',
        unidad: 'Ejecutiva',
        comite: 'Comite de Legislacion',
      ),
      Vocero(
        nombreCompleto: 'REINA TOMASA MENDOZA GARCIA',
        cedula: 'V-23489988',
        telefono: '04120237683',
        votos: 13,
        tipo: 'Suplente',
        unidad: 'Ejecutiva',
        comite: 'Comite de Legislacion',
      ),
      // Justicia de Paz Comunal
      Vocero(
        nombreCompleto: 'GUMERCINDO SERVIDEO GUTIERREZ ROMERO',
        cedula: 'V-9836997',
        telefono: '04245431144',
        votos: 26,
        tipo: 'Principal',
        unidad: 'Ejecutiva',
        comite: 'Justicia de Paz Comunal',
      ),
      Vocero(
        nombreCompleto: 'JUAN JOSE HEREDIA MUJICA',
        cedula: 'V-11547894',
        telefono: '04121046718',
        votos: 24,
        tipo: 'Suplente',
        unidad: 'Ejecutiva',
        comite: 'Justicia de Paz Comunal',
      ),
      // LICITACION Y CONTRATACIONES PUBLICAS
      Vocero(
        nombreCompleto: 'YULEIDI VIRGINIA MACHADO VELASQUEZ',
        cedula: 'V-30715871',
        telefono: '04121242768',
        votos: 31,
        tipo: 'Principal',
        unidad: 'Ejecutiva',
        comite: 'Licitacion y Contrataciones Publicas',
      ),
      Vocero(
        nombreCompleto: 'YAMIRA YAMELYS LEON',
        cedula: 'V-12964904',
        telefono: 'No registrado',
        votos: 24,
        tipo: 'Suplente',
        unidad: 'Ejecutiva',
        comite: 'Licitacion y Contrataciones Publicas',
      ),
    ];
  }
}
