import '../models/vocero.dart';

class AdendumCajaAgua {
  static List<Vocero> voceros() {
    return [
      // Comité de Legislación
      Vocero(
        nombreCompleto: 'ANDREA VIRGINIA CORTEZ ALVAREZ',
        cedula: 'V-30759158',
        telefono: '04145699748',
        votos: 25,
        tipo: 'Principal',
        unidad: 'Ejecutiva',
        comite: 'Comite de Legislacion',
      ),
      Vocero(
        nombreCompleto: 'LORENA MARIA GIL BULLON',
        cedula: 'V-17505067',
        telefono: '04169366050',
        votos: 4,
        tipo: 'Suplente',
        unidad: 'Ejecutiva',
        comite: 'Comite de Legislacion',
      ),
      // Contrataciones y Licitaciones Publicas
      Vocero(
        nombreCompleto: 'MARIA AUXILIADORA MENDOZA GARCIA',
        cedula: 'V-25146230',
        telefono: '04145033010',
        votos: 28,
        tipo: 'Principal',
        unidad: 'Ejecutiva',
        comite: 'Contrataciones y Licitaciones Publicas',
      ),
      Vocero(
        nombreCompleto: 'SINAI VANESSA CANELON RODRIGUEZ',
        cedula: 'V-30880741',
        telefono: '04169366050',
        votos: 3,
        tipo: 'Suplente',
        unidad: 'Ejecutiva',
        comite: 'Contrataciones y Licitaciones Publicas',
      ),
    ];
  }
}
