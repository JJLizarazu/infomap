import 'package:flutter/material.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CampusLocation {
  final String id;
  final String name;
  final String description;
  final LatLng coordinate;
  final IconData icon;

  CampusLocation({
    required this.id,
    required this.name,
    required this.description,
    required this.coordinate,
    this.icon = Icons.location_on,
  });
}

final List<CampusLocation> infocalLocations = [

  // ===================================================
  // ÁREA ADMINISTRATIVA
  // ===================================================

  CampusLocation(
    id: 'adm_general',
    name: 'Administración',
    description: 'Dirección General y Académica. Atención principal.',
    coordinate: const LatLng(-17.371792, -66.142222),
    icon: FontAwesomeIcons.buildingColumns,
  ),
  CampusLocation(
    id: 'adm_servicios',
    name: 'Servicios Generales',
    description: 'Mantenimiento y logística del campus.',
    coordinate: const LatLng(-17.371404, -66.141884),
    icon: FontAwesomeIcons.toolbox,
  ),
  CampusLocation(
    id: 'adm_ti',
    name: 'Soporte Técnico (TI)',
    description: 'Asistencia informática y redes.',
    coordinate: const LatLng(-17.371481, -66.142230),
    icon: FontAwesomeIcons.headset,
  ),
  CampusLocation(
    id: 'adm_cajas',
    name: 'Cajas y Finanzas',
    description: 'Pago de mensualidades y trámites.',
    coordinate: const LatLng(-17.371803, -66.141632),
    icon: FontAwesomeIcons.cashRegister,
  ),
  CampusLocation(
    id: 'adm_info',
    name: 'Informaciones',
    description: 'Consultas generales y orientación a estudiantes nuevos.',
    coordinate: const LatLng(-17.371907, -66.142276),
    icon: FontAwesomeIcons.circleInfo,
  ),

  // ===================================================
  // SERVICIOS Y ÁREAS COMUNES
  // ===================================================

  CampusLocation(
    id: 'srv_kiosco',
    name: 'Kiosco / Cafetería',
    description: 'Venta de snacks, almuerzos y bebidas.',
    coordinate: const LatLng(-17.371556, -66.141760),
    icon: Icons.fastfood_rounded,
  ),
  CampusLocation(
    id: 'srv_cancha',
    name: 'Cancha',
    description: 'Espacio recreativo y deportivo.',
    coordinate: const LatLng(-17.371637, -66.142186),
    icon: Icons.sports_soccer,
  ),
  CampusLocation(
    id: 'srv_biblio',
    name: 'Biblioteca',
    description: 'Sala de lectura y consulta de libros.',
    coordinate: const LatLng(-17.371698, -66.141672),
    icon: FontAwesomeIcons.bookOpen,
  ),
  CampusLocation(
    id: 'srv_almacen',
    name: 'Almacenes',
    description: 'Depósito de materiales y equipos.',
    coordinate: const LatLng(-17.371261, -66.141505),
    icon: FontAwesomeIcons.boxesStacked,
  ),
  CampusLocation(
    id: 'srv_wc',
    name: 'Baños',
    description: 'Servicios higiénicos (Hombres y Mujeres).',
    coordinate: const LatLng(-17.371167, -66.141714),
    icon: FontAwesomeIcons.restroom,
  ),

  // ===================================================
  // BLOQUE I (Informática/Industrial)
  // ===================================================

  CampusLocation(
    id: 'blk_i_3',
    name: 'Laboratorio I3',
    description: 'Sala de cómputo.',
    coordinate: const LatLng(-17.371578, -66.141910),
    icon: FontAwesomeIcons.computer,
  ),

  // ===================================================
  // BLOQUE F (Aulas Teóricas y Labs)
  // ===================================================
  // --- Planta Baja / Piso 1 ---

  CampusLocation(
    id: 'blk_f_103',
    name: 'Laboratorio F103',
    description: 'Sala de cómputo. Planta Baja.',
    coordinate: const LatLng(-17.371191, -66.141876),
    icon: FontAwesomeIcons.computer,
  ),
  CampusLocation(
    id: 'blk_f_102',
    name: 'Aula F102',
    description: 'Aula teórica. Planta Baja.',
    coordinate: const LatLng(-17.371177, -66.141941),
    icon: FontAwesomeIcons.chalkboardUser,
  ),
  CampusLocation(
    id: 'blk_f_101',
    name: 'Aula F101',
    description: 'Aula teórica. Planta Baja.',
    coordinate: const LatLng(-17.371152, -66.141999),
    icon: FontAwesomeIcons.chalkboardUser,
  ),

  // --- Piso 2 ---

  CampusLocation(
    id: 'blk_f_203',
    name: 'Aula F203',
    description: 'Aula teórica. Segundo Piso.',
    coordinate: const LatLng(-17.371191, -66.141876),
    icon: FontAwesomeIcons.chalkboardUser,
  ),
  CampusLocation(
    id: 'blk_f_202',
    name: 'Aula F202',
    description: 'Aula teórica. Segundo Piso.',
    coordinate: const LatLng(-17.371177, -66.141941),
    icon: FontAwesomeIcons.chalkboardUser,
  ),
  CampusLocation(
    id: 'blk_f_201',
    name: 'Aula F201',
    description: 'Aula teórica. Segundo Piso.',
    coordinate: const LatLng(-17.371152, -66.141999),
    icon: FontAwesomeIcons.chalkboardUser,
  ),

  // --- Piso 3 ---

  CampusLocation(
    id: 'blk_f_303',
    name: 'Aula F303',
    description: 'Aula teórica. Tercer Piso.',
    coordinate: const LatLng(-17.371191, -66.141876),
    icon: FontAwesomeIcons.chalkboardUser,
  ),
  CampusLocation(
    id: 'blk_f_302',
    name: 'Aula F302',
    description: 'Aula teórica. Tercer Piso.',
    coordinate: const LatLng(-17.371177, -66.141941),
    icon: FontAwesomeIcons.chalkboardUser,
  ),
  CampusLocation(
    id: 'blk_f_301',
    name: 'Aula F301',
    description: 'Aula teórica. Tercer Piso.',
    coordinate: const LatLng(-17.371152, -66.141999),
    icon: FontAwesomeIcons.chalkboardUser,
  ),

  // ===================================================
  // BLOQUE A
  // ===================================================

  CampusLocation(
    id: 'blk_a_1',
    name: 'Laboratorio A1',
    description: 'Sala de cómputo.',
    coordinate: const LatLng(-17.371873, -66.142026),
    icon: FontAwesomeIcons.computer,
  ),

  // ===================================================
  // BLOQUE H (Talleres y Electrónica)
  // ===================================================

  CampusLocation(
    id: 'blk_h_4',
    name: 'Laboratorio H4',
    description: 'Sala de cómputo.',
    coordinate: const LatLng(-17.371545, -66.142007),
    icon: FontAwesomeIcons.computer,
  ),
  CampusLocation(
    id: 'blk_h_3',
    name: 'Aula H3',
    description: 'Taller de Electrónica.',
    coordinate: const LatLng(-17.371439, -66.142211),
    icon: FontAwesomeIcons.microchip,
  ),
  CampusLocation(
    id: 'blk_h_2',
    name: 'Laboratorio H2',
    description: 'Laboratorio de Redes y Telecom.',
    coordinate: const LatLng(-17.371541, -66.142251),
    icon: FontAwesomeIcons.networkWired,
  ),
];