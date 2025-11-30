import 'package:flutter/material.dart';
import 'package:info/config/theme.dart';
import 'package:info/screens/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _onboardingData = [
    {
      "title": "¡BIENVENIDO/A!",
      "desc": "¿Eres nuevo en Infocal? Sabemos que el campus es grande. No te preocupes, estamos aquí para guiarte.",
      "image": "assets/images/intro_1.png",
    },
    {
      "title": "¿BUSCAS TU AULA?",
      "desc": "Encuentra tu clase, laboratorios y oficinas en segundos con nuestro mapa 3D interactivo.",
      "image": "assets/images/intro_2.png",
    },
    {
      "title": "¿NECESITAS AYUDA?",
      "desc": "Contacta con soporte técnico o administración directamente desde la app. Estamos para servirte.",
      "image": "assets/images/intro_3.png",
    },
  ];

  void _finishOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('seenOnboarding', true);

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.gradientLight, AppColors.gradientDark],
          ),
        ),
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (value) => setState(() => _currentPage = value),
                itemCount: _onboardingData.length,
                itemBuilder: (context, index) => OnboardingContent(
                  title: _onboardingData[index]["title"]!,
                  desc: _onboardingData[index]["desc"]!,
                  image: _onboardingData[index]["image"]!,
                  isFirst: index == 0,
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        _onboardingData.length,
                            (index) => buildDot(index: index),
                      ),
                    ),
                    const SizedBox(height: 25),
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () {
                          if (_currentPage == _onboardingData.length - 1) {
                            _finishOnboarding();
                          } else {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeIn,
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.accentRed.withOpacity(0.6),
                          foregroundColor: Colors.white,
                          shadowColor: Colors.black.withOpacity(0.5),
                          elevation: 10,
                          side: BorderSide(
                              color: Colors.white.withOpacity(0.2), width: 1),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)),
                        ),
                        child: Text(
                          _currentPage == _onboardingData.length - 1
                              ? "¡COMENZAR!"
                              : "SIGUIENTE",
                          style: const TextStyle(
                              fontSize: 16,
                              letterSpacing: 1.5,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  AnimatedContainer buildDot({required int index}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.only(right: 5),
      height: 6,
      width: _currentPage == index ? 25 : 6,
      decoration: BoxDecoration(
        color: _currentPage == index ? AppColors.accentRed : Colors.white30,
        borderRadius: BorderRadius.circular(3),
        boxShadow: [
          if (_currentPage == index)
            BoxShadow(
                color: AppColors.accentRed.withOpacity(0.5),
                blurRadius: 5,
                spreadRadius: 1)
        ],
      ),
    );
  }
}

class OnboardingContent extends StatelessWidget {
  final String title, desc, image;
  final bool isFirst;

  const OnboardingContent({
    super.key,
    required this.title,
    required this.desc,
    required this.image,
    this.isFirst = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),
          Image.asset(
            image,
            height: isFirst ? 320 : 250,
            fit: BoxFit.contain,
          ),
          const Spacer(),
          Text(
            title,
            style: Theme.of(context).textTheme.displayLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const Spacer(),
        ],
      ),
    );
  }
}