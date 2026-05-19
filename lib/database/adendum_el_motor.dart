import '../models/vocero.dart';

class AdendumElMotor {
  static List<Vocero> voceros() {
    return [
      // Comité de Legislación
      Vocero(
        nombreCompleto: 'ELISA STEPHANIE PEÑA MUJICA',
        cedula: 'V-20042599',
        telefono: '04144827012',
        votos: 40,
        tipo: 'Principal',
        unidad: 'Ejecutiva',
        comite: 'Comite de Legislacion',
      ),
      Vocero(
        nombreCompleto: 'MARIANNYS JOSE MENDOZA GUEVARA',
        cedula: 'V-23573975',
        telefono: '04165658144',
        votos: 13,
        tipo: 'Suplente',
        unidad: 'Ejecutiva',
        comite: 'Comite de Legislacion',
      ),
      // Justicia de Paz Comunal
      Vocero(
        nombreCompleto: 'ORLANDO JOSE MENDOZA MENDOZA',
        cedula: 'V-7380764',
        telefono: '04166577201',
        votos: 36,
        tipo: 'Principal',
        unidad: 'Ejecutiva',
        comite: 'Justicia de Paz Comunal',
      ),
      Vocero(
        nombreCompleto: 'JOSE RAMON GOMEZ',
        cedula: 'V-4609166',
        telefono: '04165542919',
        votos: 14,
        tipo: 'Suplente',
        unidad: 'Ejecutiva',
        comite: 'Justicia de Paz Comunal',
      ),
      // Juventud
      Vocero(
        nombreCompleto: 'MARIANA IDELMAR FERNANDEZ NELO',
        cedula: 'V-20389123',
        telefono: '04264366301',
        votos: 34,
        tipo: 'Principal',
        unidad: 'Ejecutiva',
        comite: 'Juventud',
      ),
      Vocero(
        nombreCompleto: 'STHEFANY ANDREA MELENDEZ MENDOZA',
        cedula: 'V-25630968',
        telefono: '04145522924',
        votos: 19,
        tipo: 'Suplente',
        unidad: 'Ejecutiva',
        comite: 'Juventud',
      ),
    ];
  }
}
