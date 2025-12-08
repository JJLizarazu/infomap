import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_html/flutter_html.dart';
import 'package:info/config/theme.dart';
import 'package:info/data/anuncio.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  List<Anuncio> _anuncios = [];
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _fetchNoticias();
  }

  Future<void> _fetchNoticias() async {
    try {
      // ------------------------
      // AQUI ESTA LA API !!!! :D
      // ------------------------
      final url = Uri.parse('https://siic.infocalcbba.edu.bo/rosa/webservices/anuncio/lista');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(utf8.decode(response.bodyBytes));
        if (mounted) {
          setState(() {
            _anuncios = data.map((json) => Anuncio.fromJson(json)).toList();
            _isLoading = false;
          });
        }
      } else {
        throw Exception('Error del servidor'); // Por si no logra conectarse
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _hasError = true;
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
            "Comunicados Oficiales",
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 22, fontFamily: 'Montserrat')
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: AppColors.primaryBlue,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.primaryBlue, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: Colors.grey.shade100, height: 1),
        ),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator(color: AppColors.primaryBlue));
    }

    if (_hasError) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(FontAwesomeIcons.triangleExclamation, size: 50, color: Colors.grey.shade300),
              const SizedBox(height: 20),
              Text(
                "No pudimos conectar con Infocal", // Por si hay error en el servidor mostrar un mensaje bonito
                style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                "Verifica tu conexión a internet.",
                style: TextStyle(color: Colors.grey.shade400, fontSize: 12),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _isLoading = true;
                      _hasError = false;
                    });
                    _fetchNoticias();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryBlue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text("Reintentar"),
                ),
              )
            ],
          ),
        ),
      );
    }

    if (_anuncios.isEmpty) {
      return const Center(child: Text("No hay comunicados recientes."));
    }

    // LISTA DE ANUNCIOS
    return RefreshIndicator(
      onRefresh: _fetchNoticias,
      color: AppColors.primaryBlue,
      child: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: _anuncios.length,
        separatorBuilder: (context, index) => const SizedBox(height: 15),
        itemBuilder: (context, index) {
          final anuncio = _anuncios[index];
          return _buildNewsCard(context, anuncio);
        },
      ),
    );
  }

  // TARJETA DE LISTA DE LOS ANUNCIOS
  Widget _buildNewsCard(BuildContext context, Anuncio anuncio) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _showAnuncioDetail(context, anuncio),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.primaryBlue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        "COMUNICADO",
                        style: const TextStyle(
                            fontSize: 10,
                            color: AppColors.primaryBlue,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.5
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      anuncio.fecha.split(' ').take(3).join(' '), // Fecha corta
                      style: TextStyle(fontSize: 12, color: Colors.grey.shade400, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Título
                Text(
                  anuncio.titulo,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Colors.black87,
                    height: 1.3,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),

                // Resumen
                Text(
                  anuncio.resumen,
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600, height: 1.5),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 15),
                // Botón "Leer más" implícito
                Row(
                  children: [
                    Text(
                      "Leer completo",
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: AppColors.secondaryBlue
                      ),
                    ),
                    const SizedBox(width: 5),
                    Icon(Icons.arrow_forward_rounded, size: 14, color: AppColors.secondaryBlue),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  // DETALLE DE NOTICIA
  void _showAnuncioDetail(BuildContext context, Anuncio anuncio) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Pantalla completa
      backgroundColor: Colors.white,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 1.0, // Empieza full screen
        minChildSize: 0.9,
        maxChildSize: 1.0,
        expand: false,
        builder: (_, controller) => Column(
          children: [
            // Header del Modal
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 40),
                  Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(10))
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.close_rounded, size: 20, color: Colors.black54),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                controller: controller,
                padding: const EdgeInsets.symmetric(horizontal: 30),
                children: [
                  // Metadatos Superiores
                  Row(
                    children: [
                      Icon(FontAwesomeIcons.calendarDay, size: 12, color: Colors.grey.shade400),
                      const SizedBox(width: 6),
                      Text(
                        anuncio.fecha,
                        style: TextStyle(color: Colors.grey.shade500, fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  Text(
                    anuncio.titulo,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      fontFamily: 'Montserrat',
                      color: AppColors.primaryBlue,
                      height: 1.2,
                      letterSpacing: -0.5,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      CircleAvatar(
                        radius: 12,
                        backgroundColor: AppColors.primaryBlue,
                        child: const Icon(FontAwesomeIcons.user, size: 12, color: Colors.white),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("Publicado por:", style: TextStyle(fontSize: 10, color: Colors.grey)),
                            Text(
                              anuncio.autor,
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black87),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const Divider(height: 40, thickness: 1),

                  Html(
                    data: anuncio.contenidoHtml,
                    style: {
                      "body": Style(
                        fontSize: FontSize(16.0),
                        lineHeight: LineHeight(1.8),
                        color: Colors.black87,
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.w400,
                        margin: Margins.zero,
                        padding: HtmlPaddings.zero,
                      ),
                      "p": Style(
                        margin: Margins.only(bottom: 15),
                        textAlign: TextAlign.justify,
                      ),
                      "strong": Style(
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryBlue
                      ),
                      "li": Style(
                        margin: Margins.only(bottom: 8),
                      ),
                    },
                  ),

                  const SizedBox(height: 60),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}