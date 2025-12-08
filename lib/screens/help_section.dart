import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:info/config/theme.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:info/screens/privacy_policy_screen.dart';
import 'package:info/screens/tutorial_screen.dart';
import 'package:info/screens/news_screen.dart';

class HelpSection extends StatelessWidget {
  const HelpSection({super.key});

  Future<void> _launchWhatsApp() async {
    const phone = "+59177493013";
    const message = "Hola! Soy estudiante de Infocal, necesito ayuda con...";
    final Uri url = Uri.parse("https://wa.me/$phone?text=${Uri.encodeComponent(message)}");

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('No se pudo abrir WhatsApp');
    }
  }

  void _showInfoDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue.withOpacity(0.08),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.info_rounded, size: 45, color: AppColors.primaryBlue),
              ),
              const SizedBox(height: 25),

              Text(
                "Acerca de InfoMap",
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  color: AppColors.primaryBlue,
                  fontSize: 22,
                  letterSpacing: -0.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 15),

              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: const TextStyle(color: Colors.black87, fontFamily: 'Montserrat', fontSize: 13, height: 1.5),
                  children: [
                    const TextSpan(text: "Diseñado y Desarrollado por:\n"),
                    TextSpan(
                      text: "Juan Jose Lizarazu Quiroga",
                      style: TextStyle(fontWeight: FontWeight.w900, color: Colors.grey.shade800),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Para ayudar a los estudiantes de Infocal a encontrar sus aulas.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade500, fontSize: 11),
              ),

              const Divider(height: 40, thickness: 1),

              const Text(
                "Al usar esta aplicación aceptas los Términos y Condiciones.",
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                height: 45,
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const PrivacyPolicyScreen()),
                    );
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: AppColors.secondaryBlue.withOpacity(0.1),
                    foregroundColor: AppColors.primaryBlue,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text("Ver Política de Privacidad", style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),

              const SizedBox(height: 10),

              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Cerrar", style: TextStyle(color: Colors.grey.shade400)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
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
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "CENTRO DE AYUDA",
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    color: AppColors.primaryBlue,
                    height: 1.0,
                    fontSize: 32,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "¿Tienes dudas?",
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.grey.shade600,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 50),

                _buildHelpCard(
                  context,
                  icon: Icons.newspaper_rounded,
                  title: "Noticias y Anuncios",
                  subtitle: "Comunicados oficiales en tiempo real.",
                  color: Colors.orange,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const NewsScreen()),
                    );
                  },
                ),

                const SizedBox(height: 20),

                _buildHelpCard(
                  context,
                  icon: FontAwesomeIcons.whatsapp,
                  title: "Soporte Técnico",
                  subtitle: "Chat directo con Soporte Técnico.",
                  color: const Color(0xFF25D366),
                  onTap: _launchWhatsApp,
                ),

                const SizedBox(height: 20),

                _buildHelpCard(
                  context,
                  icon: Icons.school_rounded,
                  title: "Tutorial de Uso",
                  subtitle: "Aprende a usar la aplicación.",
                  color: AppColors.accentRed,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const TutorialScreen()),
                    );
                  },
                ),

                const Spacer(),

                Center(
                  child: Material(
                    color: Colors.white,
                    elevation: 5,
                    shadowColor: AppColors.primaryBlue.withOpacity(0.3),
                    shape: const CircleBorder(),
                    child: InkWell(
                      onTap: () => _showInfoDialog(context),
                      customBorder: const CircleBorder(),
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        child: const Icon(
                          Icons.info_outline_rounded,
                          color: AppColors.primaryBlue,
                          size: 30,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),
                const Center(
                  child: Text(
                    "Info & Privacidad",
                    style: TextStyle(color: Colors.black26, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 90),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHelpCard(
      BuildContext context, {
        required IconData icon,
        required String title,
        required String subtitle,
        required Color color,
        required VoidCallback onTap,
      }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(25),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 28),
                ),
                const SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.primaryBlue,
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey.shade200, size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/*
* // BOTÓN 0: NOTICIAS (NUEVO)
                _buildHelpCard(
                  context,
                  icon: Icons.newspaper_rounded, // Icono de periódico
                  title: "Noticias y Anuncios",
                  subtitle: "Comunicados oficiales en tiempo real.",
                  color: Colors.orange, // Color distintivo
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const NewsScreen()),
                    );
                  },
                ),

                const SizedBox(height: 20),

---

### ¿Qué vas a lograr con esto?

Cuando le muestres esto al docente:
1.  Abrirás la app (que funciona perfecto con mapas 3D).
2.  Irás a Ayuda -> Noticias.
3.  Saldrá un círculo de carga.
4.  **¡BAM!** Saldrá la lista real de anuncios que él puso en su sistema ("Agasajo del estudiante", "Beca Trabajo", etc.).
5.  Abrirás uno y se verá el contenido formateado.

Ahí le dices: **"Ingeniero, la conexión está hecha. Mi app ya habla con los servidores de Infocal."**

¡Dale con todo! Si te sale algún error rojo al compilar, avísame. 🚀*/