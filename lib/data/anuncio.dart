class Anuncio {
  final int id;
  final String titulo;
  final String fecha;
  final String resumen;
  final String contenidoHtml; // Aquí estoy guardando el texto largo con HTML
  final String autor;

  Anuncio({
    required this.id,
    required this.titulo,
    required this.fecha,
    required this.resumen,
    required this.contenidoHtml,
    required this.autor,
  });

  // Este es mi traductor de JSON a Objeto Dart
  factory Anuncio.fromJson(Map<String, dynamic> json) {
    return Anuncio(
      // En caso de no leer bien pongo un sustituto :D!
      id: json['id_anuncio'] ?? 0,
      titulo: json['titulo'] ?? 'Sin Título',
      fecha: json['fecha'] ?? '',
      resumen: json['resumen'] ?? '',
      contenidoHtml: json['contenido'] ?? '',
      autor: json['nombre'] ?? 'Infocal',
    );
  }
}