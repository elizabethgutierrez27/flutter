import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

class SlideInfo {
  final String title;
  final String caption;
  final String imageUrl;
  final List<Color> gradientColors;

  SlideInfo(this.title, this.caption, this.imageUrl, this.gradientColors);
}

final slides = <SlideInfo>[
  SlideInfo(
    'Disfruta',
    'Sit sint proident eu consequat ad ut sit eu non pariatur labore veniam.',
    'images/bailando.png',
    [Color(0xFF6A1B9A), Color(0xFF8E24AA)], // morado fuerte
  ),
  SlideInfo(
    'Entrega',
    'Eiusmod enim deserunt deserunt consectetur fugiat aliquip dolore Lorem laboris velit deserunt commodo nisi minim.',
    'images/entrega-de-paquetes.png',
    [Color(0xFF2E7D32), Color(0xFF66BB6A)], // verde fuerte
  ),
  SlideInfo(
    'Comida',
    'Excepteur eu elit reprehenderit non culpa Lorem consectetur adipisicing irure velit commodo elit sit sint.',
    'images/hamburguesa.png',
    [Color(0xFF43A047), Color(0xFFB2FF59)], // verde degradado
  ),
];

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  final PageController pageViewController = PageController();
  bool endReached = false;

  @override
  void initState() {
    super.initState();
    pageViewController.addListener(() {
      final page = pageViewController.page ?? 0;
      if (!endReached && page >= (slides.length - 1.5)) {
        setState(() {
          endReached = true;
        });
      }
    });
  }

  @override
  void dispose() {
    pageViewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: pageViewController,
            physics: const BouncingScrollPhysics(),
            children: slides
                .map((slideData) => _Slide(
                      title: slideData.title,
                      caption: slideData.caption,
                      imageUrl: slideData.imageUrl,
                      gradientColors: slideData.gradientColors,
                    ))
                .toList(),
          ),

          // Botón salir
          Positioned(
            right: 20,
            top: 50,
            child: TextButton(
              onPressed: () => context.pop(),
              child: const Text(
                'Salir',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),

          // Botón comenzar
          if (endReached)
            Positioned(
              bottom: 30,
              right: 30,
              child: FadeInRight(
                duration: const Duration(seconds: 1),
                child: FilledButton(
                  onPressed: () => context.go('/inicio'),
                  child: const Text('Comenzar'),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  final String title;
  final String caption;
  final String imageUrl;
  final List<Color> gradientColors;

  const _Slide({
    required this.title,
    required this.caption,
    required this.imageUrl,
    required this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleLarge?.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        );
    final captionStyle = Theme.of(context).textTheme.bodySmall?.copyWith(
          color: Colors.white.withOpacity(0.9),
        );

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center, // centrar imagen y textos
          children: [
            if (imageUrl.endsWith('.json'))
              Lottie.asset(imageUrl)
            else
              FadeInDown(
                child: Center(
                  child: Image.asset(
                    imageUrl,
                    height: 200,
                    color: Colors.white.withOpacity(0.9),
                    colorBlendMode: BlendMode.modulate,
                  ),
                ),
              ),
            const SizedBox(height: 30),
            FadeIn(
              duration: const Duration(seconds: 1),
              child: Text(title, style: titleStyle, textAlign: TextAlign.center),
            ),
            const SizedBox(height: 15),
            Text(
              caption,
              style: captionStyle,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
