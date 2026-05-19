import '../models/vocero.dart';

class AdendumBrisaPedregal {
  static List<Vocero> voceros() {
    return [
      // Comité de Legislación
      Vocero(
        nombreCompleto: 'MARIANELA DEL CARMEN PAEZ PINEDA',
        cedula: 'V-19416568',
        telefono: '04126749964',
        votos: 32,
        tipo: 'Principal',
        unidad: 'Ejecutiva',
        comite: 'Comite de Legislacion',
      ),
      Vocero(
        nombreCompleto: 'CARLOS LUIS DUARTE LOPEZ',
        cedula: 'V-24399767',
        telefono: '04245648811',
        votos: 25,
        tipo: 'Suplente',
        unidad: 'Ejecutiva',
        comite: 'Comite de Legislacion',
      ),
      // Justicia de Paz Comunal
      Vocero(
        nombreCompleto: 'RAMON ANTONIO SUAREZ MENDOZA',
        cedula: 'V-10747414',
        telefono: '04125167093',
        votos: 41,
        tipo: 'Principal',
        unidad: 'Ejecutiva',
        comite: 'Justicia de Paz Comunal',
      ),
      Vocero(
        nombreCompleto: 'JOSE ALBERTO TORREALBA PAREDES',
        cedula: 'V-16347891',
        telefono: '04163539198',
        votos: 14,
        tipo: 'Suplente',
        unidad: 'Ejecutiva',
        comite: 'Justicia de Paz Comunal',
      ),
      // Juventud
      Vocero(
        nombreCompleto: 'ISBELY CARITO ALVAREZ PERAZA',
        cedula: 'V-24158498',
        telefono: '04121544061',
        votos: 34,
        tipo: 'Principal',
        unidad: 'Ejecutiva',
        comite: 'Juventud',
      ),
      Vocero(
        nombreCompleto: 'EDISON JOSUE PERAZA',
        cedula: 'V-31015684',
        telefono: '04140523291',
        votos: 12,
        tipo: 'Suplente',
        unidad: 'Ejecutiva',
        comite: 'Juventud',
      ),
    ];
  }
}
