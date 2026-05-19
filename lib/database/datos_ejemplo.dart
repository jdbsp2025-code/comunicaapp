import 'consejo_ali_primera.dart';
import 'consejo_brisa_pedregal.dart';
import 'consejo_antonio_jose_sucre.dart';
import 'consejo_caja_agua.dart';
import 'consejo_cuatro_cobres.dart';
import 'consejo_ezequiel_zamora.dart';
import 'consejo_el_cacao.dart';
import 'consejo_el_esfuerzo.dart';
import 'consejo_el_motor.dart';
import 'consejo_pueblo_abajo.dart';
import 'consejo_los_jabillos.dart';
import 'consejo_los_jabillos_2.dart';
import 'consejo_chavez_vive.dart';
import '../models/consejo_comunal.dart';

class DatosEjemplo {
  static ConsejoComunal crearAliPrimera() => ConsejoAliPrimera.crear();
  static ConsejoComunal crearBrisaPedregal() => ConsejoBrisaPedregal.crear();
  static ConsejoComunal crearAntonioJoseSucre() =>
      ConsejoAntonioJoseSucre.crear();
  static ConsejoComunal crearCajaAgua() => ConsejoCajaAgua.crear();
  static ConsejoComunal crearCuatroCobres() => ConsejoCuatroCobres.crear();
  static ConsejoComunal crearEzequielZamora() => ConsejoEzequielZamora.crear();
  static ConsejoComunal crearElCacao() => ConsejoElCacao.crear();
  static ConsejoComunal crearElEsfuerzo() => ConsejoElEsfuerzo.crear();
  static ConsejoComunal crearElMotor() => ConsejoElMotor.crear();
  static ConsejoComunal crearPuebloAbajo() => ConsejoPuebloAbajo.crear();
  static ConsejoComunal crearLosJabillos() => ConsejoLosJabillos.crear();
  static ConsejoComunal crearLosJabillos2() => ConsejoLosJabillos2.crear();
  static ConsejoComunal crearChavezVive() => ConsejoChavezVive.crear();

  static List<ConsejoComunal> todosLosConsejos() {
    return [
      ConsejoAliPrimera.crear(),
      ConsejoBrisaPedregal.crear(),
      ConsejoAntonioJoseSucre.crear(),
      ConsejoCajaAgua.crear(),
      ConsejoCuatroCobres.crear(),
      ConsejoEzequielZamora.crear(),
      ConsejoElCacao.crear(),
      ConsejoElEsfuerzo.crear(),
      ConsejoElMotor.crear(),
      ConsejoPuebloAbajo.crear(),
      ConsejoLosJabillos.crear(),
      ConsejoLosJabillos2.crear(),
      ConsejoChavezVive.crear(),
    ];
  }

  static List<String> nombresConsejos() {
    return [
      'ALI PRIMERA',
      'BRISA DEL PEDREGAL',
      'ANTONIO JOSE DE SUCRE',
      'CAJA DE AGUA',
      'CUATRO COBRES',
      'EZEQUIEL ZAMORA',
      'EL CACAO',
      'EL ESFUERZO 2021',
      'EL MOTOR',
      'PUEBLO ABAJO',
      'LOS JABILLOS',
      'LOS JABILLOS 2',
      'CHAVEZ VIVE',
    ];
  }
}
