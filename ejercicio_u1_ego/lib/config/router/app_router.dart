import 'package:ejercicio_u1_ego/presentation/screens/explorar/explorar_screen.dart';
import 'package:ejercicio_u1_ego/presentation/screens/inicio/inicio_screen.dart';
import 'package:ejercicio_u1_ego/presentation/screens/intro/intro_screen.dart';
import 'package:ejercicio_u1_ego/presentation/screens/perfil/perfil_screen.dart';
import 'package:go_router/go_router.dart';


final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/', 
      builder: (context, state) => IntroScreen()
    ),
    GoRoute(
      path: '/inicio', 
      builder: (context, state) => InicioScreen()
    ),
    GoRoute(
      path: '/explorar', 
      builder: (context, state) => ExplorarScreen()
    ),
    GoRoute(
      path: '/perfil', 
      builder: (context, state) => PerfilScreen()
    ),
  ],
);
