import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:tenten/features/auth/presentation/auth_controller.dart';
import 'package:tenten/features/auth/presentation/login_screen.dart';
import 'package:tenten/features/auth/presentation/welcome_screen.dart';
import 'package:tenten/features/friends/presentation/home_screen.dart';
import 'package:tenten/features/profile/presentation/profile_screen.dart';
import 'package:tenten/features/voice/presentation/voice_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final auth = ref.watch(authStateProvider);
  return GoRouter(
    initialLocation: '/welcome',
    redirect: (context, state) {
      final loggedIn = auth.value != null;
      final authRoutes = state.uri.path == '/welcome' || state.uri.path == '/login';
      if (!loggedIn && !authRoutes) return '/welcome';
      if (loggedIn && authRoutes) return '/home';
      return null;
    },
    routes: [
      GoRoute(path: '/welcome', builder: (context, state) => const WelcomeScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
      GoRoute(path: '/profile', builder: (context, state) => const ProfileScreen()),
      GoRoute(
        path: '/voice/:friendId',
        builder: (context, state) => VoiceScreen(friendId: state.pathParameters['friendId']!),
      ),
    ],
  );
});
