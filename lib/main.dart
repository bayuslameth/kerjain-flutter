import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'core/network/api_client.dart';
import 'core/storage/local_storage.dart';

import 'features/auth/providers/auth_provider.dart';
import 'features/auth/repositories/auth_repository.dart';

import 'features/auth/screens/login_screen.dart';
import 'features/auth/screens/register_screen.dart';
import 'features/auth/screens/splash_screen.dart';

import 'shared/layouts/main_layout.dart';

import 'features/home/screens/home_screen.dart';
import 'features/explore/screens/explore_screen.dart';

import 'features/bookings/screens/booking_list_screen.dart';
import 'features/bookings/screens/booking_detail_screen.dart';

import 'features/messages/screens/message_list_screen.dart';

import 'features/profile/screens/profile_screen.dart';

import 'features/services/screens/service_detail_screen.dart';
import 'features/services/screens/service_form_screen.dart';

// TODO: Firebase & FCM Setup
// 1. Create Firebase project at console.firebase.google.com
// 2. Add Android app with package name com.kerjain.app
// 3. Download google-services.json -> android/app/
// 4. Add to android/build.gradle:
//    classpath 'com.google.gms:google-services:4.4.0'
// 5. Add to android/app/build.gradle:
//    apply plugin: 'com.google.gms.google-services'

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // TODO: uncomment when firebase is configured
  // await NotificationService.initialize();

  final localStorage = LocalStorage();

  final apiClient = ApiClient(storage: localStorage);

  final authRepository = AuthRepository(
    apiClient: apiClient,
    localStorage: localStorage,
  );

  final authProvider = AuthProvider(authRepository: authRepository);

  await authProvider.initialize();

  runApp(
    ChangeNotifierProvider.value(
      value: authProvider,
      child: KerjainApp(authProvider: authProvider),
    ),
  );
}

GoRouter buildRouter(AuthProvider authProvider) {
  return GoRouter(
    initialLocation: '/',
    refreshListenable: authProvider,

    redirect: (context, state) {
      final isLoggedIn = authProvider.isLoggedIn;
      final initialized = authProvider.initialized;

      final isAuthRoute =
          state.matchedLocation == '/login' ||
          state.matchedLocation == '/register';

      final isSplash = state.matchedLocation == '/';

      if (!initialized) {
        return '/';
      }

      if (!isLoggedIn && !isAuthRoute && !isSplash) {
        return '/login';
      }

      if (isLoggedIn && isAuthRoute) {
        return '/home';
      }

      return null;
    },

    routes: [
      // SPLASH
      GoRoute(path: '/', builder: (context, state) => const SplashScreen()),

      // AUTH
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),

      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),

      // MAIN SHELL
      ShellRoute(
        builder: (context, state, child) {
          return MainLayout(child: child);
        },

        routes: [
          // HOME
          GoRoute(
            path: '/home',
            builder: (context, state) => const HomeScreen(),
          ),

          // EXPLORE
          GoRoute(
            path: '/explore',
            builder: (context, state) => const ExploreScreen(),
          ),

          // BOOKINGS
          GoRoute(
            path: '/bookings',
            builder: (context, state) => const BookingListScreen(),
          ),

          // MESSAGES
          GoRoute(
            path: '/messages',
            builder: (context, state) => const MessageListScreen(),
          ),

          // PROFILE
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),

      // CREATE SERVICE
      GoRoute(
        path: '/services/create',
        builder: (context, state) => const ServiceFormScreen(isEdit: false),
      ),

      // SERVICE DETAIL
      GoRoute(
        path: '/services/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;

          return ServiceDetailScreen(id: id);
        },
      ),

      // BOOKING DETAIL
      GoRoute(
        path: '/bookings/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;

          return BookingDetailScreen(id: id);
        },
      ),
    ],
  );
}

class KerjainApp extends StatelessWidget {
  final AuthProvider authProvider;

  const KerjainApp({super.key, required this.authProvider});

  @override
  Widget build(BuildContext context) {
    final router = buildRouter(authProvider);

    return MaterialApp.router(
      title: 'KerjaIn',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF0A0A0A),

        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFE8192C),
          background: Color(0xFF0A0A0A),
        ),

        fontFamily: 'DMSans',
      ),

      routerConfig: router,
    );
  }
}
