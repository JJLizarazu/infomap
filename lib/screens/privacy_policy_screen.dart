import 'package:flutter/material.dart';
import 'package:info/config/theme.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              AppColors.secondaryBlue.withOpacity(0.15),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
                child: Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.primaryBlue, size: 20),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Text(
                        "Políticas de Privacidad",
                        style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          color: AppColors.primaryBlue,
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const Divider(height: 1, thickness: 1, color: Colors.black12),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeaderDate("Última actualización: Noviembre 2025"),

                      _buildSectionTitle("1. Introducción y Alcance"),
                      _buildParagraph(
                          "Esta política de privacidad rige el uso de la aplicación móvil 'InfoMap', diseñada y desarrollada por Juan Jose Lizarazu Quiroga. La aplicación es una herramienta de geolocalización creada exclusivamente para facilitar la ubicación de aulas y edificios dentro del campus de Infocal Tupuraya Cochabamba."
                      ),

                      _buildSectionTitle("2. ¿Qué información obtenemos?"),
                      _buildSubTitle("Información proporcionada por el usuario"),
                      _buildParagraph(
                          "La Aplicación no requiere un registro de cuenta obligatorio que solicite datos personales sensibles (como nombre real, dirección de casa o teléfono) para su funcionamiento básico de navegación."
                      ),
                      _buildSubTitle("Información recopilada automáticamente"),
                      _buildParagraph(
                          "Para el correcto funcionamiento técnico, la aplicación puede acceder a cierta información del dispositivo, incluyendo:"
                      ),
                      _buildBullet("Modelo del dispositivo móvil."),
                      _buildBullet("Versión del sistema operativo (Android/iOS)."),
                      _buildBullet("Datos de rendimiento para evitar cierres inesperados."),

                      _buildSectionTitle("3. Ubicación y GPS (Importante)"),
                      _buildParagraph(
                          "¿La aplicación recopila información de ubicación precisa en tiempo real?"
                      ),
                      _buildHighlightBox(
                          "SÍ, pero con fines exclusivos de navegación local."
                      ),
                      _buildParagraph(
                          "Usamos la tecnología GPS para determinar tu posición actual dentro del campus y mostrarte la ruta hacia tu aula. \n\n"
                              "IMPORTANTE: No compartimos tu ubicación en tiempo real con otros usuarios, ni la almacenamos en servidores externos para rastrearte fuera del uso de la app."
                      ),

                      _buildSectionTitle("4. Gestión de Permisos"),
                      _buildParagraph(
                          "Si no deseas que usemos tu ubicación, puedes desactivar los servicios de localización en la configuración de tu teléfono. Sin embargo, esto implica que la función principal de navegación y mapas 3D no funcionará correctamente."
                      ),

                      _buildSectionTitle("5. Terceros y Mapas"),
                      _buildParagraph(
                          "Para renderizar los mapas visuales, utilizamos servicios de tecnología abierta como MapLibre y OpenFreeMap. Al usar la app, aceptas que el tráfico de datos necesario para descargar los mapas (teselas) sea procesado bajo los estándares de estos proveedores."
                      ),

                      _buildSectionTitle("6. Seguridad de los Datos"),
                      _buildParagraph(
                          "Nos preocupa proteger la confidencialidad de su información. Utilizamos prácticas de programación segura para garantizar que ningún otro usuario tenga acceso a la información de tu dispositivo a través de la aplicación."
                      ),

                      _buildSectionTitle("7. Cambios en la Política"),
                      _buildParagraph(
                          "Esta Política de privacidad puede actualizarse ocasionalmente para reflejar mejoras en la aplicación. Se recomienda consultar esta sección regularmente. El uso continuado de la aplicación se considera una aprobación de todos los cambios."
                      ),

                      _buildSectionTitle("8. Contacto"),
                      _buildParagraph(
                          "Si tienes preguntas sobre nuestras prácticas de privacidad o encuentras algún error en la aplicación, comunícate directamente con el desarrollador a través de la sección de Soporte Técnico en la aplicación."
                      ),

                      const SizedBox(height: 40),
                      Center(
                        child: Text(
                          "Copyright © 2025 InfoMap.\nTodos los derechos reservados.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Colors.grey.shade400,
                              fontSize: 12,
                              fontWeight: FontWeight.bold
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),

              Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryBlue.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, -5),
                    )
                  ],
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryBlue,
                      foregroundColor: Colors.white,
                      elevation: 5,
                      shadowColor: AppColors.primaryBlue.withOpacity(0.4),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text(
                      "HE LEÍDO Y ENTENDIDO",
                      style: TextStyle(
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1,
                          fontSize: 16
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildHeaderDate(String date) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.secondaryBlue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        date,
        style: const TextStyle(
          color: AppColors.primaryBlue,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15, top: 20),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w900, // Extra Bold
          color: AppColors.primaryBlue,
          height: 1.2,
        ),
      ),
    );
  }

  Widget _buildSubTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 5),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildParagraph(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 15,
          height: 1.6,
          color: Colors.grey.shade700,
          fontWeight: FontWeight.w500,
        ),
        textAlign: TextAlign.justify,
      ),
    );
  }

  Widget _buildBullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 6),
            child: Icon(Icons.circle, size: 6, color: AppColors.accentRed),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey.shade700,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHighlightBox(String text) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 15),
      padding: const EdgeInsets.all(15),
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3CD),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFFFEEBA)),
      ),
      child: Row(
        children: [
          const Icon(Icons.warning_amber_rounded, color: Color(0xFF856404)),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Color(0xFF856404),
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}